From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Fri, 10 May 2024 09:20:47 +0000
Message-ID: <243448.c2104261484@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2104261484
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @patmuk try -r flag with the diff command.

Sure - sorry for the oversight!
```
 /usr/bin/diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/ ../.toolchain/flutter-local/flutter/bin/cache/               
Only in ../.toolchain/flutter-local/flutter/bin/cache: .dartignore
Only in ../.toolchain/flutter-local/flutter/bin/cache: LICENSE.dart_sdk_archive.md
Only in ../.toolchain/flutter-local/flutter/bin/cache: android-internal-build-artifacts.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: android-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: artifacts
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/dart and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/dart differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/dartaotruntime and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/dartaotruntime differ
Only in ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/resources/devtools: devtools_extensions
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/analysis_server.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/analysis_server.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/dart2js.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/dart2js.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/dart2wasm_product.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/dart2wasm_product.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/dartdev.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/dartdev.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/dartdevc.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/dartdevc.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/frontend_server.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/frontend_server.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/frontend_server_aot.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/frontend_server_aot.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/gen_kernel_aot.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/gen_kernel_aot.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/kernel-service.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/kernel-service.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/snapshots/kernel_worker.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/snapshots/kernel_worker.dart.snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/utils/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/utils/gen_snapshot differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/bin/utils/wasm-opt and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/bin/utils/wasm-opt differ
diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/dartdoc_options.yaml ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/dartdoc_options.yaml
5c5
<     uriTemplate: 'https://github.com/dart-lang/sdk/blob/bc4150a9a23da4b3497c1d76b196e97a3e10b6cc/sdk/%f%#L%l%'
---
>     uriTemplate: 'https://github.com/dart-lang/sdk/blob/c09cb46304325cc59890ef685d33f5e022da047e/sdk/%f%#L%l%'
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/dart2js_platform.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/dart2js_platform.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/dart2js_server_platform.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/dart2js_server_platform.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/dart2wasm_js_compatibility_outline.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/dart2wasm_js_compatibility_outline.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/dart2wasm_js_compatibility_platform.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/dart2wasm_js_compatibility_platform.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/dart2wasm_outline.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/dart2wasm_outline.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/dart2wasm_platform.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/dart2wasm_platform.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/ddc_outline.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/ddc_outline.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/ddc_platform.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/ddc_platform.dill differ
Only in /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/js_runtime: .packages
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/vm_platform_strong.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/vm_platform_strong.dill differ
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/lib/_internal/vm_platform_strong_product.dill and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/lib/_internal/vm_platform_strong_product.dill differ
diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/revision ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/revision
1c1
< bc4150a9a23da4b3497c1d76b196e97a3e10b6cc
---
> c09cb46304325cc59890ef685d33f5e022da047e
diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk/version ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk/version
1c1
< 3.3.2
---
> 3.3.3
Only in ../.toolchain/flutter-local/flutter/bin/cache: downloads
Only in ../.toolchain/flutter-local/flutter/bin/cache: engine-dart-sdk.stamp
diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter.version.json ../.toolchain/flutter-local/flutter/bin/cache/flutter.version.json
2,4c2
<   "devToolsVersion": "2.31.1",
<   "flutterVersion": "3.19.4",
<   "frameworkVersion": "3.19.4",
---
>   "frameworkVersion": "3.19.5",
7,11c5,11
<   "frameworkRevision": "nixpkgs000000000000000000000000000000000",
<   "frameworkCommitDate": "1970-01-01 00:00:00",
<   "engineRevision": "a5c24f538d05aaf66f7972fb23959d8cafb9f95a",
<   "dartSdkVersion": "3.3.2"
< }
---
>   "frameworkRevision": "300451adae589accbece3490f4396f10bdf15e6e",
>   "frameworkCommitDate": "2024-03-27 21:54:07 -0500",
>   "engineRevision": "e76c956498841e1ab458577d3892003e553e4f3c",
>   "dartSdkVersion": "3.3.3",
>   "devToolsVersion": "2.31.1",
>   "flutterVersion": "3.19.5"
> }
\ No newline at end of file
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_sdk.stamp
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter_tools.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/flutter_tools.snapshot differ
diff -r /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter_tools.stamp ../.toolchain/flutter-local/flutter/bin/cache/flutter_tools.stamp
1c1
< ab75bef3f909337abfe7d3b7de1ed74c1a3866fc
---
> 300451adae589accbece3490f4396f10bdf15e6e:
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_version_check.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_web_sdk
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_web_sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: font-subset.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: gradle_wrapper.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: ios-deploy.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: ios-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: libimobiledevice.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: libplist.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: linux-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: lockfile
Only in ../.toolchain/flutter-local/flutter/bin/cache: macos-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: material_fonts.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: openssl.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: pkg
Only in ../.toolchain/flutter-local/flutter/bin/cache: usbmuxd.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: windows-sdk.stamp
```
>i think the default flutter binary comes from flutter-wrapped. in my case apart from version difference every necessary artifact is prepared in the other folder. I will try a more complex project.

Oh, I noticed now that I diffed 'unwrapped' - but `which flutter` points to the 'wrapped' directory in the nix store. So (note to myself ;)) the nix flutter package installed both :)

Thus I can confirm: `Unwrapped` (In my case `/nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/artifacts`) is empty, and `wrapped` (`/nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/ `) has content, diffed with the local flutter installation:
```
› /usr/bin/diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/  ../.toolchain/flutter-local/flutter/bin/cache/artifacts 
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-profile/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-profile/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/LICENSE.gen_snapshot.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/LICENSE.gen_snapshot.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-profile/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-profile/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-release/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-release/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-release/darwin-x64/LICENSE.gen_snapshot.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-release/darwin-x64/LICENSE.gen_snapshot.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-release/darwin-x64/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-release/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-release/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-release/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-profile/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-profile/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/LICENSE.gen_snapshot.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/LICENSE.gen_snapshot.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-profile/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-profile/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-release/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-release/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/LICENSE.gen_snapshot.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/LICENSE.gen_snapshot.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-release/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-release/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-profile/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-profile/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/LICENSE.gen_snapshot.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/LICENSE.gen_snapshot.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-profile/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-profile/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-release/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-release/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-release/darwin-x64/LICENSE.gen_snapshot.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-release/darwin-x64/LICENSE.gen_snapshot.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-release/darwin-x64/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-release/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-release/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-release/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x86/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x86/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x86/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x86/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x86-jit-release/LICENSE.flutter_jar_zip.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x86-jit-release/LICENSE.flutter_jar_zip.md
5,7c5,7
< The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/shell/platform/android).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/shell/platform/android](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/shell/platform/android).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x86-jit-release/flutter.jar and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x86-jit-release/flutter.jar differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/common/LICENSE.flutter_patched_sdk.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/common/LICENSE.flutter_patched_sdk.md
5,7c5,7
< The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/build/archives).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/build/archives).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/common/flutter_patched_sdk/platform_strong.dill and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/common/flutter_patched_sdk/platform_strong.dill differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/common/flutter_patched_sdk/vm_outline_strong.dill and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/common/flutter_patched_sdk/vm_outline_strong.dill differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/common/flutter_patched_sdk_product/platform_strong.dill and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/common/flutter_patched_sdk_product/platform_strong.dill differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/common/flutter_patched_sdk_product/vm_outline_strong.dill and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/common/flutter_patched_sdk_product/vm_outline_strong.dill differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/A/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/Current/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework.zip and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework.zip differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/LICENSE.artifacts.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/LICENSE.artifacts.md
5,7c5,7
< The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/build/archives).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/build/archives).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/LICENSE.font_subset.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/LICENSE.font_subset.md
5,7c5,7
< The source code is hosted at [flutter/engine/tools/font_subset](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/tools/font_subset).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/tools/font_subset](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/tools/font_subset).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/const_finder.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/const_finder.dart.snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/flutter_tester and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/flutter_tester differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/font-subset and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/font-subset differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/frontend_server.dart.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/frontend_server.dart.snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_arm64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_x64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_x64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/impellerc and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/impellerc differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/isolate_snapshot.bin and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/isolate_snapshot.bin differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/libpath_ops.dylib and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/libpath_ops.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/libtessellator.dylib and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/libtessellator.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/A/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/Current/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework.zip and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework.zip differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/LICENSE.artifacts.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/LICENSE.artifacts.md
5,7c5,7
< The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/build/archives).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/build/archives).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_arm64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_x64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_x64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/A/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/Current/FlutterMacOS and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework.zip and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework.zip differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/LICENSE.artifacts.md ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/LICENSE.artifacts.md
5,7c5,7
< The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/build/archives).
< The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky/packages/sky_engine/LICENSE) 
< and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/a5c24f538d05aaf66f7972fb23959d8cafb9f95a/sky_engine.zip).
---
> The source code is hosted at [flutter/engine/build/archives](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/build/archives).
> The license for this bundle is hosted at [flutter/engine/sky/packages/sky_engine/LICENSE](https://github.com/flutter/engine/tree/e76c956498841e1ab458577d3892003e553e4f3c/sky/packages/sky_engine/LICENSE) 
> and [sky_engine.zip](https://storage.googleapis.com/flutter_infra_release/flutter/e76c956498841e1ab458577d3892003e553e4f3c/sky_engine.zip).
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_arm64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_x64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_x64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeDirectory and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeDirectory differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeRequirements-1 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeRequirements-1 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeResources
9c9
<               RjCj8EVn4xR7+sXVXms1FFnM90k=
---
>               /EwVWboqlzYSYsKuJKy64WRGlJs=
77c77
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
89c89
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
97c97
<               rr5gpOfWtmk6sdz41tnU5o1YMpk=
---
>               kxgdbC6h4izJRCsu65pLG7a49MU=
165c165
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
177c177
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
190c190
<                       RjCj8EVn4xR7+sXVXms1FFnM90k=
---
>                       /EwVWboqlzYSYsKuJKy64WRGlJs=
194c194
<                       EP/SKRCBKemll05eEvfjyY3QQUSqDDV0AjT34m+wXoc=
---
>                       RIqzafAB2HP4U8y6wuLbU7iqBBBEvz1MmP8yT6CkXLs=
377c377
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
381c381
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
410c410
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
414c414
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
432c432
<                       rr5gpOfWtmk6sdz41tnU5o1YMpk=
---
>                       kxgdbC6h4izJRCsu65pLG7a49MU=
436c436
<                       4+A+Ie7bkmpBTm4vY0ez+lpyXVdr1IEzSOzFYMEI28k=
---
>                       CSsmtYy0MBpKFY0D7qsakyHvWgyt2dq/c6oqEC54HdY=
619c619
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
623c623
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
652c652
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
656c656
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeSignature and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/_CodeSignature/CodeSignature differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeDirectory and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeDirectory differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeRequirements-1 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeRequirements-1 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeResources
9c9
<               Fe1Xb0j62NFEYtRqH8s/FXIqQK4=
---
>               IZP5AIQl+W2JrQtmxOSSxUDzpr4=
77c77
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
89c89
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
97c97
<               Rm+4jvcGkgS7LNcBQirR5IzzZcA=
---
>               0/J7ifTfvLpOu/ODcR024plzWk0=
165c165
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
177c177
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
190c190
<                       Fe1Xb0j62NFEYtRqH8s/FXIqQK4=
---
>                       IZP5AIQl+W2JrQtmxOSSxUDzpr4=
194c194
<                       RhuHV9hW3zfz46RUlm066TybGMqJTBshDLfd5OmJkyk=
---
>                       rAR+flVONab5wNHkHNAvsgZUW66QzRs4qbz3d755hlY=
377c377
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
381c381
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
410c410
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
414c414
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
432c432
<                       Rm+4jvcGkgS7LNcBQirR5IzzZcA=
---
>                       0/J7ifTfvLpOu/ODcR024plzWk0=
436c436
<                       4lJVjjHTZG1RdNocRE6r5aGqJV98zmK3E2hcF0bFD38=
---
>                       qkushe9MdU/3xPOr3yNenZ2iZ6jhfNreTyqCcrqiyjo=
619c619
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
623c623
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
652c652
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
656c656
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeSignature and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/_CodeSignature/CodeSignature differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/gen_snapshot_arm64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/gen_snapshot_arm64 differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeDirectory and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeDirectory differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeRequirements-1 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeRequirements-1 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeResources
9c9
<               I1YCcLJjJDhMysqX5j5D83h1VYU=
---
>               ouWP51FWtza73cKNagTpxjoHF3I=
77c77
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
89c89
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
97c97
<               0Hzuu7RhtU0ORAiF1VSulPhDpCs=
---
>               6sIGv8H+mr/aMDJerRbm6AHozWk=
165c165
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
177c177
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
190c190
<                       I1YCcLJjJDhMysqX5j5D83h1VYU=
---
>                       ouWP51FWtza73cKNagTpxjoHF3I=
194c194
<                       n6iLuWgOc5BwXKnFxWgE3EOZZ9AM+A9B55SwVj937as=
---
>                       F3VTDzcv9+Uy/2xc4y0ttgKJpJrv9PSR9qES8nmc3As=
377c377
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
381c381
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
410c410
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
414c414
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
432c432
<                       0Hzuu7RhtU0ORAiF1VSulPhDpCs=
---
>                       6sIGv8H+mr/aMDJerRbm6AHozWk=
436c436
<                       RDTG4n9g/DGP4dS4hDOLrQQ690RJv+OyBLt3wzkSidM=
---
>                       2hgHYykHz/zRQqSfi4k5qazIX+tn4HLYHvNvpPJkhRs=
619c619
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
623c623
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
652c652
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
656c656
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeSignature and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/_CodeSignature/CodeSignature differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/Info.plist
9c9
<                       <string>ios-arm64</string>
---
>                       <string>ios-arm64_x86_64-simulator</string>
14a15
>                               <string>x86_64</string>
17a19,20
>                       <key>SupportedPlatformVariant</key>
>                       <string>simulator</string>
21c24
<                       <string>ios-arm64_x86_64-simulator</string>
---
>                       <string>ios-arm64</string>
27d29
<                               <string>x86_64</string>
31,32d32
<                       <key>SupportedPlatformVariant</key>
<                       <string>simulator</string>
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeDirectory and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeDirectory differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeRequirements-1 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeRequirements-1 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeResources
9c9
<               NjZE71i+if7tu7SKdQ88j/No+ew=
---
>               oFo7YE7QBxWvqnWukl80uipMJy4=
77c77
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
89c89
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
97c97
<               YZt2z8s0lYtbfWka/gr2xG5avN4=
---
>               wHMvAHuE7VbKrhKhoMYYH578kkM=
165c165
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
177c177
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
190c190
<                       NjZE71i+if7tu7SKdQ88j/No+ew=
---
>                       oFo7YE7QBxWvqnWukl80uipMJy4=
194c194
<                       RVTPSJZhRjKm+/Ag4cgGU4i3J/VljX6L90GBel04/K0=
---
>                       VOFGxV0oQmFIMe6wqQtX/9AZGgqG5y6JPlLa8srAfZY=
377c377
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
381c381
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
410c410
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
414c414
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
432c432
<                       YZt2z8s0lYtbfWka/gr2xG5avN4=
---
>                       wHMvAHuE7VbKrhKhoMYYH578kkM=
436c436
<                       URHpA4YnadefRpsZVcLujorrhyEMLCS7gqxCKTWvv3I=
---
>                       jt9zyyV2WghWEHevrRhKsn68Sy0N+PkiFZXu0jQO2wc=
619c619
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
623c623
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
652c652
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
656c656
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeSignature and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/_CodeSignature/CodeSignature differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/gen_snapshot_arm64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/gen_snapshot_arm64 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/Info.plist
9c9
<                       <string>ios-arm64_x86_64-simulator</string>
---
>                       <string>ios-arm64</string>
15d14
<                               <string>x86_64</string>
19,20d17
<                       <key>SupportedPlatformVariant</key>
<                       <string>simulator</string>
24c21
<                       <string>ios-arm64</string>
---
>                       <string>ios-arm64_x86_64-simulator</string>
29a27
>                               <string>x86_64</string>
32a31,32
>                       <key>SupportedPlatformVariant</key>
>                       <string>simulator</string>
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeDirectory and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeDirectory differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeRequirements-1 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeRequirements-1 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeResources
9c9
<               zKP+xo/FrM+zGDHhlXZDBsH6lk4=
---
>               Pka+xI6Ws7q9mI07WVR8rlTj9dA=
77c77
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
89c89
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
97c97
<               wDUuiTQ00ZfWEpV51TYa/2DbIVQ=
---
>               hoqLElNMXnpKS8FVYbgaONphztU=
165c165
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
177c177
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
190c190
<                       zKP+xo/FrM+zGDHhlXZDBsH6lk4=
---
>                       Pka+xI6Ws7q9mI07WVR8rlTj9dA=
194c194
<                       3ZzW3uCmnIVw3l1Igo8kMr2zvbTNAguOEvqsArLC7vE=
---
>                       qa1f4MclFOeOm0C5Mhh3uiMtyG2cJfA1SuFNoFKlQ64=
377c377
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
381c381
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
410c410
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
414c414
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
432c432
<                       wDUuiTQ00ZfWEpV51TYa/2DbIVQ=
---
>                       hoqLElNMXnpKS8FVYbgaONphztU=
436c436
<                       rdpuE1NnIRjNupyRJu80cdCVMadeQov6cFux5OQn198=
---
>                       sbxk7ROAZ4pM5A2nX9KAC3rFiTxWwIxbDkb2OJCmjAY=
619c619
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
623c623
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
652c652
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
656c656
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeSignature and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/_CodeSignature/CodeSignature differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/Info.plist
9c9
<                       <string>ios-arm64</string>
---
>                       <string>ios-arm64_x86_64-simulator</string>
14a15
>                               <string>x86_64</string>
17a19,20
>                       <key>SupportedPlatformVariant</key>
>                       <string>simulator</string>
21c24
<                       <string>ios-arm64_x86_64-simulator</string>
---
>                       <string>ios-arm64</string>
27d29
<                               <string>x86_64</string>
31,32d32
<                       <key>SupportedPlatformVariant</key>
<                       <string>simulator</string>
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeDirectory and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeDirectory differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeRequirements-1 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeRequirements-1 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeResources
9c9
<               aLCNSlhDbTN2v2dsg3TsKHuqeso=
---
>               yf7sfvbjertLvzs7dHhoLmU4uVM=
77c77
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
89c89
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
97c97
<               FavLN9S0bmcN6VtdN0Nj3hrhv9s=
---
>               3AGUoFScGzkdneY29KNfCajs6mI=
165c165
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
177c177
<               ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>               h1lK/Nfuz0skToW7cU+7hPrLy9k=
190c190
<                       aLCNSlhDbTN2v2dsg3TsKHuqeso=
---
>                       yf7sfvbjertLvzs7dHhoLmU4uVM=
194c194
<                       BCKo6Hj5/7FPeorZisDu6LTnOHqx0N17xxwDe7sEx6c=
---
>                       /ZVc7/NDSC8MqoeNIc02PxkbOqHoNgN0PgsfMRIb6p8=
377c377
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
381c381
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
410c410
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
414c414
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
432c432
<                       FavLN9S0bmcN6VtdN0Nj3hrhv9s=
---
>                       3AGUoFScGzkdneY29KNfCajs6mI=
436c436
<                       d6UjdzyaYqjKmCZb6578xUAdMXQC7cPmrybXdRQT+po=
---
>                       KjXHxPwMk1PnDzFK/rW42WRUh+Kb1nvYhCXZYbD1ErY=
619c619
<                       5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>                       4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
623c623
<                       QymPLYcmpRNl+5ouyc0NcY4+L1uOQvyqjapkWNh3gv8=
---
>                       IGR0U5ZZZ4amdYIzGzavTpW63AHuOqPblokedZRG3bg=
652c652
<                       ynQcvOfX7Kn/Awl3uyCYpPJr1wU=
---
>                       h1lK/Nfuz0skToW7cU+7hPrLy9k=
656c656
<                       qvJCrd3au16SPI/6dL2PoZMufM5A5kEATufmW6LDWFM=
---
>                       DjFLAkQqfbP1qyGnvhqQE8WLB5V6/2d9+TJi30EKqhY=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeSignature and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/_CodeSignature/CodeSignature differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Info.plist
26c26
<   <string>a5c24f538d05aaf66f7972fb23959d8cafb9f95a</string>
---
>   <string>e76c956498841e1ab458577d3892003e553e4f3c</string>
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/_CodeSignature/CodeResources
73c73
<               5JfMeyGj5h9Q9pIqt3Ee70B6CG4=
---
>               4h4j8sv5dl7Tn/xCcbUeqZHdBTo=
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/gen_snapshot_arm64 and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/gen_snapshot_arm64 differ
diff -r /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/gradle_wrapper/gradlew ../.toolchain/flutter-local/flutter/bin/cache/artifacts/gradle_wrapper/gradlew
1c1
< #!/nix/store/93haq4cas597hmsmvq3g59rjf02c5frw-bash-5.2p26/bin/bash
---
> #!/usr/bin/env bash
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/ios-deploy/ios-deploy and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/ios-deploy/ios-deploy differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/idevicescreenshot and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/libimobiledevice/idevicescreenshot differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/idevicesyslog and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/libimobiledevice/idevicesyslog differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/libimobiledevice-1.0.6.dylib and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/libimobiledevice/libimobiledevice-1.0.6.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libplist/libplist-2.0.3.dylib and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/libplist/libplist-2.0.3.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/openssl/libcrypto.1.1.dylib and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/openssl/libcrypto.1.1.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/openssl/libssl.1.1.dylib and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/openssl/libssl.1.1.dylib differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/usbmuxd/iproxy and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/usbmuxd/iproxy differ
Binary files /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/usbmuxd/libusbmuxd-2.0.6.dylib and ../.toolchain/flutter-local/flutter/bin/cache/artifacts/usbmuxd/libusbmuxd-2.0.6.dylib differ
```
