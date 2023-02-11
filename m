From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: 3.3.8 -> 3.7.3
Date: Sat, 11 Feb 2023 01:20:18 +0000
Message-ID: <215754.c1426555209@nixpkgs.nixlore.dev>
In-Reply-To: <215754@nixpkgs.nixlore.dev>
References: <215754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215754#issuecomment-1426555209
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[        ] [ +201 ms] release_bundle_linux-arm64_assets: Starting due to {}
[        ] [+1534 ms] Manifest contained wildcard assets. Inserting missing file into build graph to force rerun. for more information see #56466.
[   +4 ms] [ +377 ms] shaderc command: [/build/tmp.CoDzApmuTx/.cache/flutter/artifacts/engine/linux-arm64/impellerc, --sksl, --iplr, --sl=/build/source/build/flutter_assets/shaders/ink_sparkle.frag, --spirv=/build/source/build/flutter_assets/shaders/ink_sparkle.frag.spirv, --input=/nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag, --input-type=frag, --remap-samplers, --include=/nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders, --include=/build/tmp.CoDzApmuTx/.cache/flutter/artifacts/engine/linux-arm64/shader_lib]
[        ] [+1404 ms] Compilation to SkSL failed.
[   +1 ms]            /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag: GLSL to SPIRV failed; Compilation error. 3 error(s) and 1 warning(s).
[31m[   +1 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag: warning: (version, profile) forced to be (460, core), while in source code it is (320, es)[22m[39m
[31m[   +2 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag:9: error: '#include' : Included file not found. for header name: flutter/runtime_effect.glsl[22m[39m
[31m[   +1 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag:93: error: 'FlutterFragCoord' : no matching overloaded function found[22m[39m
[31m[   +1 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag:93: error: '=' :  cannot convert from ' const float' to ' temp 2-component vector of float'[22m[39m
[        ] [  +71 ms] Persisting file store
[        ] [ +139 ms] Done persisting file store
[   +1 ms] [ +126 ms] Target release_bundle_linux-arm64_assets failed: ShaderCompilerException: Shader compilation of "/nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag" to "/build/source/build/flutter_assets/shaders/ink_sparkle.frag" failed with exit code 1.
[        ]            impellerc stdout:
[        ]            impellerc stderr:
[        ]            Compilation to SkSL failed.
[        ]            /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag: GLSL to SPIRV failed; Compilation error. 3 error(s) and 1 warning(s).
[31m[   +1 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag: warning: (version, profile) forced to be (460, core), while in source code it is (320, es)[22m[39m
[31m[   +1 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag:9: error: '#include' : Included file not found. for header name: flutter/runtime_effect.glsl[22m[39m
[31m[   +1 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag:93: error: 'FlutterFragCoord' : no matching overloaded function found[22m[39m
[31m[   +1 ms] [1m           /nix/store/lh0pa5ih2szla6zrg3ndcr77dylwv42f-flutter-3.7.3-unwrapped/packages/flutter/lib/src/material/shaders/ink_sparkle.frag:93: error: '=' :  cannot convert from ' const float' to ' temp 2-component vector of float'[22m[39m
[        ]            #0      ShaderCompiler.compileShader (package:flutter_tools/src/build_system/targets/shader_compiler.dart:202:9)
[        ]            <asynchronous suspension>
[   +1 ms]            #1      copyAssets.<anonymous closure> (package:flutter_tools/src/build_system/targets/assets.dart:127:25)
[        ]            <asynchronous suspension>
[        ]            #2      Future.wait.<anonymous closure> (dart:async/future.dart:522:21)
[        ]            <asynchronous suspension>
[        ]            #3      copyAssets (package:flutter_tools/src/build_system/targets/assets.dart:98:3)
[        ]            <asynchronous suspension>
[        ]            #4      BundleLinuxAssets.build (package:flutter_tools/src/build_system/targets/linux.dart:141:29)
[        ]            <asynchronous suspension>
[        ]            #5      _BuildInstance._invokeInternal (package:flutter_tools/src/build_system/build_system.dart:847:9)
[        ]            <asynchronous suspension>
[        ]            #6      FlutterBuildSystem.build (package:flutter_tools/src/build_system/build_system.dart:614:16)
[        ]            <asynchronous suspension>
[        ]            #7      AssembleCommand.runCommand (package:flutter_tools/src/commands/assemble.dart:337:32)
[        ]            <asynchronous suspension>
[   +1 ms]            #8      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1257:27)
[        ]            <asynchronous suspension>
[   +1 ms]            #9      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)
[        ]            <asynchronous suspension>
[        ]            #10     CommandRunner.runCommand (package:args/command_runner.dart:209:13)
[        ]            <asynchronous suspension>
[        ]            #11     FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:278:9)
[        ]            <asynchronous suspension>
[   +1 ms]            #12     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)
[        ]            <asynchronous suspension>
[        ]            #13     FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:229:5)
[        ]            <asynchronous suspension>
[        ]            #14     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:64:9)
[        ]            <asynchronous suspension>
[        ]            #15     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)
[        ]            <asynchronous suspension>
[        ]            #16     main (package:flutter_tools/executable.dart:91:3)
[        ]            <asynchronous suspension>
[        ] [ +188 ms] "flutter assemble" took 516,913ms.
[        ] [  +73 ms]
[        ]            #0      throwToolExit (package:flutter_tools/src/base/common.dart:10:3)
[        ]            #1      AssembleCommand.runCommand (package:flutter_tools/src/commands/assemble.dart:354:7)
[        ]            <asynchronous suspension>
[        ]            #2      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1257:27)
[        ]            <asynchronous suspension>
[        ]            #3      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)
[        ]            <asynchronous suspension>
[        ]            #4      CommandRunner.runCommand (package:args/command_runner.dart:209:13)
[        ]            <asynchronous suspension>
[        ]            #5      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:278:9)
[        ]            <asynchronous suspension>
[        ]            #6      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)
[        ]            <asynchronous suspension>
[        ]            #7      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:229:5)
[        ]            <asynchronous suspension>
[        ]            #8      run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:64:9)
[        ]            <asynchronous suspension>
[        ]            #9      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)
[        ]            <asynchronous suspension>
[        ]            #10     main (package:flutter_tools/executable.dart:91:3)
[        ]            <asynchronous suspension>
[        ] [  +28 ms] Running 0 shutdown hooks
[        ] [   +5 ms] Shutdown hooks complete
[        ] [   +5 ms] exiting with code 1
[        ] ninja: build stopped: subcommand failed.
[[1m +192 ms[22m] Building Linux application... (completed in 561.6s)
[  +34 ms] "flutter linux" took 569,185ms.
[31m[  +69 ms] [1mBuild process failed[22m[39m
[31m[   +4 ms] [1m[22m[39m
[31m[1m           #0      throwToolExit (package:flutter_tools/src/base/common.dart:10:3)[22m[39m
[31m[1m           #1      _runBuild (package:flutter_tools/src/linux/build_linux.dart:183:5)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #2      buildLinux (package:flutter_tools/src/linux/build_linux.dart:76:5)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #3      BuildLinuxCommand.runCommand (package:flutter_tools/src/commands/build_linux.dart:86:5)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #4      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1257:27)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #5      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #6      CommandRunner.runCommand (package:args/command_runner.dart:209:13)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #7      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:278:9)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #8      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:229:5)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #10     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:64:9)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #11     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:150:19)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           #12     main (package:flutter_tools/executable.dart:91:3)[22m[39m
[31m[1m           <asynchronous suspension>[22m[39m
[31m[1m           [22m[39m
[31m[1m           [22m[39m
[  +33 ms] Running 0 shutdown hooks
[   +3 ms] Shutdown hooks complete
[   +5 ms] exiting with code 1

```
