From: "dvtkrlbs" <dvtkrlbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Fri, 10 May 2024 11:19:36 +0000
Message-ID: <243448.c2104433117@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2104433117
X-GitHub-Login: dvtkrlbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the difference on the same version
wrapped dir

Details
```
$ diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache ~/Downloads/flutter/bin/cache
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: .dartignore
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: LICENSE.dart_sdk_archive.md
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-release/darwin-x64/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/android-arm-release/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-release/darwin-x64/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/android-x64-release/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/A/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/Current/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/flutter_tester and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/flutter_tester differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/font-subset and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/font-subset differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_arm64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_x64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_x64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/impellerc and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/impellerc differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/libpath_ops.dylib and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/libpath_ops.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/libtessellator.dylib and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64/libtessellator.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/A/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/Current/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_arm64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_x64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_x64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/A/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/Current/FlutterMacOS and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_arm64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_x64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_x64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/gen_snapshot_arm64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/gen_snapshot_arm64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-profile/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/gen_snapshot_arm64 and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/engine/ios-release/gen_snapshot_arm64 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/gradle_wrapper/gradlew /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/gradle_wrapper/gradlew
1c1
< #!/nix/store/93haq4cas597hmsmvq3g59rjf02c5frw-bash-5.2p26/bin/bash
---
> #!/usr/bin/env bash
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/ios-deploy/ios-deploy and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/ios-deploy/ios-deploy differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/idevicescreenshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/libimobiledevice/idevicescreenshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/idevicesyslog and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/libimobiledevice/idevicesyslog differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/libimobiledevice-1.0.6.dylib and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/libimobiledevice/libimobiledevice-1.0.6.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libplist/libplist-2.0.3.dylib and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/libplist/libplist-2.0.3.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/openssl/libcrypto.1.1.dylib and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/openssl/libcrypto.1.1.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/openssl/libssl.1.1.dylib and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/openssl/libssl.1.1.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/usbmuxd/iproxy and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/usbmuxd/iproxy differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/usbmuxd/libusbmuxd-2.0.6.dylib and /Users/dvtkrlbs/Downloads/flutter/bin/cache/artifacts/usbmuxd/libusbmuxd-2.0.6.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/dart-sdk/bin/dart and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/dart differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/dart-sdk/bin/dartaotruntime and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/dartaotruntime differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/dart-sdk/bin/utils/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/utils/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/dart-sdk/bin/utils/wasm-opt and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/utils/wasm-opt differ
Only in /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/dart-sdk/lib/_internal/js_runtime: .packages
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: engine-dart-sdk.stamp
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/flutter.version.json /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter.version.json
2,3d1
<   "devToolsVersion": "2.31.1",
<   "flutterVersion": "3.19.4",
7,8c5,6
<   "frameworkRevision": "nixpkgs000000000000000000000000000000000",
<   "frameworkCommitDate": "1970-01-01 00:00:00",
---
>   "frameworkRevision": "68bfaea224880b488c617afe30ab12091ea8fa4e",
>   "frameworkCommitDate": "2024-03-20 15:36:31 -0700",
10,11c8,11
<   "dartSdkVersion": "3.3.2"
< }
---
>   "dartSdkVersion": "3.3.2",
>   "devToolsVersion": "2.31.1",
>   "flutterVersion": "3.19.4"
> }
\ No newline at end of file
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/flutter_tools.snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter_tools.snapshot differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/flutter_tools.stamp /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter_tools.stamp
1c1
< ab75bef3f909337abfe7d3b7de1ed74c1a3866fc
---
> 68bfaea224880b488c617afe30ab12091ea8fa4e:
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: flutter_version_check.stamp
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/flutter_web_sdk/canvaskit/canvaskit.wasm and /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter_web_sdk/canvaskit/canvaskit.wasm differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/flutter_web_sdk/canvaskit/chromium/canvaskit.wasm and /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter_web_sdk/canvaskit/chromium/canvaskit.wasm differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/flutter_web_sdk/canvaskit/skwasm.wasm and /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter_web_sdk/canvaskit/skwasm.wasm differ
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: linux-sdk.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: lockfile
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: windows-sdk.stamp
```
unwrapped dir

Details
```
$ diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache ~/Downloads/flutter/bin/cache
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: .dartignore
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: LICENSE.dart_sdk_archive.md
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: android-internal-build-artifacts.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: android-sdk.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: artifacts
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/dart and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/dart differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/dartaotruntime and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/dartaotruntime differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/utils/gen_snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/utils/gen_snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/utils/wasm-opt and /Users/dvtkrlbs/Downloads/flutter/bin/cache/dart-sdk/bin/utils/wasm-opt differ
Only in /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/js_runtime: .packages
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: downloads
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: engine-dart-sdk.stamp
diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter.version.json /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter.version.json
2,3d1
<   "devToolsVersion": "2.31.1",
<   "flutterVersion": "3.19.4",
7,8c5,6
<   "frameworkRevision": "nixpkgs000000000000000000000000000000000",
<   "frameworkCommitDate": "1970-01-01 00:00:00",
---
>   "frameworkRevision": "68bfaea224880b488c617afe30ab12091ea8fa4e",
>   "frameworkCommitDate": "2024-03-20 15:36:31 -0700",
10,11c8,11
<   "dartSdkVersion": "3.3.2"
< }
---
>   "dartSdkVersion": "3.3.2",
>   "devToolsVersion": "2.31.1",
>   "flutterVersion": "3.19.4"
> }
\ No newline at end of file
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: flutter_sdk.stamp
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter_tools.snapshot and /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter_tools.snapshot differ
diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter_tools.stamp /Users/dvtkrlbs/Downloads/flutter/bin/cache/flutter_tools.stamp
1c1
< ab75bef3f909337abfe7d3b7de1ed74c1a3866fc
---
> 68bfaea224880b488c617afe30ab12091ea8fa4e:
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: flutter_version_check.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: flutter_web_sdk
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: flutter_web_sdk.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: font-subset.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: gradle_wrapper.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: ios-deploy.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: ios-sdk.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: libimobiledevice.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: libplist.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: linux-sdk.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: lockfile
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: macos-sdk.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: material_fonts.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: openssl.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: pkg
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: usbmuxd.stamp
Only in /Users/dvtkrlbs/Downloads/flutter/bin/cache: windows-sdk.stamp
```
