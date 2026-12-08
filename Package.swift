// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "UqudoDA",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "UqudoDA",
            targets: ["UqudoDAWrapper"]),
    ],
    dependencies: [
        .package(url: "https://github.com/shield-ai-technology/shield-ptr-spm.git", exact: "2.3.0"),
    ],
    targets: [
        .target(
            name: "UqudoDAWrapper",
            dependencies: [
                .target(name: "UqudoDA"),
                .product(name: "ShieldPtr", package: "shield-ptr-spm")
            ],
            path: "Sources/UqudoDAWrapper"
        ),
        .binaryTarget(
            name: "UqudoDA",
            url: "https://rm.dev.uqudo.io/repository/uqudo-public/io/uqudo/sdk/iOS-UqudoDA/1.0.0/iOS-UqudoDA-1.0.0.zip",
            checksum: "f73ecee749a49843913e304bc7f6c05ec45e719f0654ccc3f7237e8e2fc12dde"
        )
    ]
)
