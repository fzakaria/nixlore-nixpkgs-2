From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.11] ty: 1.3.0 -> 1.4.0
Date: Sun, 13 Dec 2026 14:15:53 +0000
Message-ID: <601867.c7673898842@nixpkgs.nixlore.dev>
In-Reply-To: <601867@nixpkgs.nixlore.dev>
References: <601867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601867#issuecomment-7673898842
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601867`
Commit: `f6de00a85e65c0d18fa9ce3801b63e5e1c8e0058`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.ouster-sdk
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 15 packages built:

- python313Packages.ty
- python314Packages.ty
- python313Packages.declinate
- python314Packages.declinate
- python314Packages.rosbags
- python313Packages.rosbags
- ty
- vscode-extensions.astral-sh.ty
- ouster-cli
- python314Packages.ouster-sdk
- nixos-test-driver
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 16 packages built:

- python314Packages.declinate
- python314Packages.ty
- ty
- python313Packages.ty
- python313Packages.declinate
- vscode-extensions.astral-sh.ty
- python314Packages.rosbags
- python313Packages.rosbags
- nixos-test-driver
- python314Packages.ouster-sdk
- ouster-cli
- python313Packages.ouster-sdk
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- ouster-cli
- python313Packages.ouster-sdk
- python314Packages.ouster-sdk

  ✅ 9 packages built:

- python313Packages.ty
- python314Packages.declinate
- python313Packages.declinate
- ty
- vscode-extensions.astral-sh.ty
- python314Packages.ty
- python314Packages.rosbags
- python313Packages.rosbags
- nixos-test-driver

---

python313Packages.ouster-sdk
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>

---

Error logs: `aarch64-darwin`

ouster-cli
<pre>copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/_kwarg_aliases.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk
creating build/bdist.macosx-14.0-arm64/wheel/ouster/sdk/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/clipped_scan_source.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/reduced_frame_set_source.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/scan_ops.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/core.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core
creating build/bdist.macosx-14.0-arm64/wheel/ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/masked_frame_set_source.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/core.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/data.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/frame_ops.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/_digest.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/clipped_frame_set_source.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/zone_common.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/selected_frame_set_source.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/__init__.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/__pycache__/reduced_frame_set_source.cpython-314.pyc -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core/__pycache__
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/reduced_scan_source.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./ouster/sdk/core
copying build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/core/zone_common.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./o</pre>

python313Packages.ouster-sdk
<pre>      |                     ~~~~~~~~~~~~^~~~~~
      |                     operator&quot;&quot;_ojson
/nix/var/nix/builds/nix-25375-2607620167/source/ouster_osf/../thirdparty/jsoncons/basic_json.hpp:6459:34: warning: identifier &#x27;_ojson&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 6459 |     jsoncons::wojson operator &quot;&quot; _ojson(const wchar_t* s, std::size_t n)
      |                      ~~~~~~~~~~~~^~~~~~
      |                      operator&quot;&quot;_ojson
4 warnings generated.
[ 60%] Building CXX object ouster-sdk/ouster_viz/CMakeFiles/ouster_viz.dir/src/camera.cpp.o
[ 60%] Building CXX object ouster-sdk/ouster_viz/CMakeFiles/ouster_viz.dir/src/image.cpp.o
[ 60%] Building CXX object ouster-sdk/ouster_sensor/CMakeFiles/ouster_sensor.dir/src/sensor_frame_set_source.cpp.o
[ 63%] Linking CXX static library libouster_sensor.a
[ 63%] Built target ouster_sensor
[ 60%] Building CXX object ouster-sdk/ouster_osf/CMakeFiles/ouster_osf.dir/src/meta_extrinsics.cpp.o
[ 61%] Building CXX object ouster-sdk/ouster_viz/CMakeFiles/ouster_viz.dir/src/gltext.cpp.o
[ 61%] Building CXX object ouster-sdk/ouster_viz/CMakeFiles/ouster_viz.dir/src/misc.cpp.o
[ 65%] Building CXX object ouster-sdk/ouster_viz/CMakeFiles/ouster_viz.dir/src/glfw.cpp.o
[ 66%] Building CXX object ouster-sdk/ouster_viz/CMakeFiles/ouster_viz.dir/src/screenshot_utils.cpp.o
[ 65%] Building CXX object ouster-sdk/ouster_viz/CMakeFiles/ouster_viz.dir/src/framebuffer.cpp.o
[ 64%] Building CXX object ouster-sdk/ouster_osf/CMakeFiles/ouster_osf.dir/src/meta_streaming_info.cpp.o
In file included from /nix/var/nix/builds/nix-25375-2607620167/source/ouster_osf/src/met</pre>

python314Packages.ouster-sdk
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>
