From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Tue, 04 Apr 2023 07:05:12 +0000
Message-ID: <224090.c1495454198@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1495454198
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem to build for `linux`.
(ignore warnings and runtime errors, as the project is strictly android only.)
```
✦ ❯ flutter build linux
Running "flutter pub get" in project...
Resolving dependencies... (1.9s)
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

Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
CMake Warning (dev) at /nix/store/3ca5j5y66apri335b468qsd3vqnn381k-cmake-3.25.1/share/cmake-3.25/Modules/ExternalProject.cmake:3075 (message):
  The DOWNLOAD_EXTRACT_TIMESTAMP option was not given and policy CMP0135 is
  not set.  The policy's OLD behavior will be used.  When using a URL
  download, the timestamps of extracted files should preferably be that of
  the time of extraction, otherwise code that depends on the extracted
  contents might not be rebuilt if the URL changes.  The OLD behavior
  preserves the timestamps from the archive instead, but this is usually not
  what you want.  Update your project to the NEW behavior or specify the
  DOWNLOAD_EXTRACT_TIMESTAMP option with a value of true to avoid this
  robustness issue.
Call Stack (most recent call first):
  /nix/store/3ca5j5y66apri335b468qsd3vqnn381k-cmake-3.25.1/share/cmake-3.25/Modules/ExternalProject.cmake:4185 (_ep_add_download_command)
  CMakeLists.txt:9 (ExternalProject_Add)
This warning is for project developers.  Use -Wno-dev to suppress it.

Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Building Linux application...

project on  new_flake_test [$!?] is 📦 v0.1.0 via 🎯 v2.19.6 via 🦀 via ❄️  impure (nix-shell) took 43s
✦ ❯ flutter run -d linux
Launching lib/main.dart on Linux in debug mode...
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
CMake Warning (dev) at /nix/store/3ca5j5y66apri335b468qsd3vqnn381k-cmake-3.25.1/share/cmake-3.25/Modules/ExternalProject.cmake:3075 (message):
  The DOWNLOAD_EXTRACT_TIMESTAMP option was not given and policy CMP0135 is
  not set.  The policy's OLD behavior will be used.  When using a URL
  download, the timestamps of extracted files should preferably be that of
  the time of extraction, otherwise code that depends on the extracted
  contents might not be rebuilt if the URL changes.  The OLD behavior
  preserves the timestamps from the archive instead, but this is usually not
  what you want.  Update your project to the NEW behavior or specify the
  DOWNLOAD_EXTRACT_TIMESTAMP option with a value of true to avoid this
  robustness issue.
Call Stack (most recent call first):
  /nix/store/3ca5j5y66apri335b468qsd3vqnn381k-cmake-3.25.1/share/cmake-3.25/Modules/ExternalProject.cmake:4185 (_ep_add_download_command)
  CMakeLists.txt:9 (ExternalProject_Add)
This warning is for project developers.  Use -Wno-dev to suppress it.

Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Package libdeflate was not found in the pkg-config search path.
Perhaps you should add the directory containing `libdeflate.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libdeflate', required by 'libtiff-4', not found
Building Linux application...
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: UnimplementedError: getExternalStoragePath() has not been implemented.
#0      PathProviderPlatform.getExternalStoragePath (package:path_provider_platform_interface/path_provider_platform_interface.dart:69:5)
#1      getExternalStorageDirectory (package:path_provider/path_provider.dart:137:40)
#2      DatabaseUtils.OpenDatabase (package:project/database_objects/database_utils.dart:121:34)
#3      DatabaseUtils.results (package:project/database_objects/database_utils.dart:89:30)
#4      main (package:project/main.dart:77:46)
<asynchronous suspension>

Syncing files to device Linux...                                   197ms

Flutter run key commands.
r Hot reload. 🔥🔥🔥
R Hot restart.
h List all available interactive commands.
d Detach (terminate "flutter run" but leave application running).
c Clear the screen
q Quit (terminate the application on the device).

💪 Running with sound null safety 💪

An Observatory debugger and profiler on Linux is available at: http://127.0.0.1:39031/j-kH-pG3FLA=/
The Flutter DevTools debugger and profiler on Linux is available at: http://127.0.0.1:9100?uri=http://127.0.0.1:39031/j-kH-pG3FLA=/
flutter: Set rid.debugLock to change if/how locking the rid store is logged
flutter: Set rid.debugReply to change if/how posted replies are logged
flutter: Set rid.replyTimeout to change the default for if/when messages without reply time out

Application finished.
```
