From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Tue, 04 Apr 2023 06:51:16 +0000
Message-ID: <224090.c1495439741@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1495439741
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still got some issues on my side.

`flutter run`
```
✦ ❯ flutter run
Launching lib/main.dart on Pixel 7 Pro in debug mode...

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':app:processDebugResources'.
> A failure occurred while executing com.android.build.gradle.internal.res.LinkApplicationAndroidResourcesTask$TaskAction
   > AAPT2 aapt2-7.4.1-8841542-linux Daemon #0: Daemon startup failed
     This should not happen under normal circumstances, please file an issue if it does.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 20s
Running Gradle task 'assembleDebug'...                             20.7s
Exception: Gradle task assembleDebug failed with exit code 1
```
`flutter build apk`
```
✦ ❯ flutter build apk
Running "flutter pub get" in cst_mobile_manufacturer...
Resolving dependencies... (1.7s)
  _fe_analyzer_shared 52.0.0 (58.0.0 available)
  analyzer 5.4.0 (5.10.0 available)
  async 2.10.0 (2.11.0 available)
  characters 1.2.1 (1.3.0 available)
  charts_flutter 0.12.0 (discontinued)
  cli_util 0.3.5 (0.4.0 available)
  collection 1.17.0 (1.17.1 available)
  dart_code_metrics 5.6.0 (5.7.0 available)
  dart_code_metrics_presets 1.4.1 (1.5.0 available)
  dart_style 2.2.5 (2.3.0 available)
  ffigen 7.2.7 (7.2.10 available)
  intl 0.17.0 (0.18.0 available)
  js 0.6.5 (0.6.7 available)
  matcher 0.12.13 (0.12.15 available)
  material_color_utilities 0.2.0 (0.3.0 available)
  meta 1.8.0 (1.9.1 available)
  path 1.8.2 (1.8.3 available)
  path_provider 2.0.13 (2.0.14 available)
  path_provider_foundation 2.1.3 (2.2.1 available)
  pdf 3.9.0 (3.10.1 available)
  permission_handler_apple 9.0.7 (9.0.8 available)
  petitparser 5.1.0 (5.3.0 available)
  pointycastle 3.6.2 (3.7.2 available)
  printing 5.10.1 (5.10.3 available)
  rxdart 0.26.0 (0.27.7 available)
  shared_preferences 2.0.18 (2.1.0 available)
  shared_preferences_android 2.0.17 (2.1.0 available)
  shared_preferences_foundation 2.1.5 (2.2.0 available)
  shared_preferences_linux 2.1.5 (2.2.0 available)
  shared_preferences_platform_interface 2.1.1 (2.2.0 available)
  shared_preferences_web 2.0.6 (2.1.0 available)
  shared_preferences_windows 2.1.5 (2.2.0 available)
  sqflite 2.2.5 (2.2.6 available)
  sqflite_common 2.4.2+2 (2.4.3 available)
  test_api 0.4.16 (0.5.1 available)
  win32 3.1.3 (4.1.1 available)
Got dependencies!

💪 Building with sound null safety 💪


FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':app:mergeReleaseResources'.
> Multiple task action failures occurred:
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #0: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #1: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #2: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #3: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #4: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #6: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #5: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.
   > A failure occurred while executing com.android.build.gradle.internal.res.Aapt2CompileRunnable
      > AAPT2 aapt2-7.4.1-8841542-linux Daemon #7: Daemon startup failed
        This should not happen under normal circumstances, please file an issue if it does.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 44s
Running Gradle task 'assembleRelease'...                           45.4s
Gradle task assembleRelease failed with exit code 1
```
I don't know if this error is related to Flutter, but I haven't gotten it with the default installation (Arch Linux through AUR, now on NixOS).

A few insights from [`strace`](https://gist.github.com/MGlolenstine/ab3444d138534b8b89a9b147ac005917) that could be relevant:
- `newfstatat(AT_FDCWD, "/nix/store/s7z7q56ayhfmlggsd0gyz38zs5qpk6nn-flutter-unwrapped/bin/internal/bootstrap.sh", 0x7ffdac509d90, 0) = -1 ENOENT (No such file or directory)`
- `newfstatat(AT_FDCWD, "/nix/store/g140hmk2rdz4l6xylpwz2z6djzl9b2y5-dart-2.19.6/bin/kernel-service.dart.snapshot", 0x7ffc3a1ddfb0, 0) = -1 ENOENT (No such file or directory)`
