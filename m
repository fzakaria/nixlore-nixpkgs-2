From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Thu, 23 Mar 2023 06:28:03 +0000
Message-ID: <216294.c1480663672@nixpkgs.nixlore.dev>
In-Reply-To: <216294@nixpkgs.nixlore.dev>
References: <216294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216294#issuecomment-1480663672
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

32-bit is broken again now for me.
```
Output log:
Compiling BuildQBVH.hlsl:BuildQBVHCollapse -> BuildQBVHCollapse_spv.h...
Subprocess invocation failed. Error code -11. Additional details follow:
Environment: {'SHELL': '/nix/store/ksdblan990svayw70nqwcbqpjih8kivy-bash-5.2-p15/bin/bash', '_PYTHON_HOST_PLATFORM': 'linux-i686', 'NIX_BUILD_CORES': '16', 'configureFlags': '', 'CTEST_OUTPUT_ON_FAILURE': '1', 'me>
Command arguments: ['dxc', '-fspv-target-env=vulkan1.1', '-spirv', '-E', 'BuildQBVHCollapse', '-DAMD_VULKAN', '-DAMD_VULKAN_DXC', '-DAMD_VULKAN_SPV', '-DGPURT_BUILD_RTIP2', '-fvk-use-scalar-layout', '-Od', '-Vd', >
Expected empty output: False
Working directory: /build/amdvlk-src/build/gpurt/src/pipelines/spv/BuildQBVHCollapse
Stdout:

Stderr:

Failed to compile Vulkan shader config ShaderConfig< Path: BuildQBVH.hlsl, EntryPoint: BuildQBVHCollapse, OutputName: None, BaseLogicalId: None, RootSignaturePath: None, Defines: None, GroupTag: BVH >
Compilation failed for shader InitScanExclusiveInt4DLB
Output log:
Compiling ScanExclusiveInt4DLB.hlsl:InitScanExclusiveInt4DLB -> InitScanExclusiveInt4DLB_spv.h...
Subprocess invocation failed. Error code -11. Additional details follow:
Environment: {'SHELL': '/nix/store/ksdblan990svayw70nqwcbqpjih8kivy-bash-5.2-p15/bin/bash', '_PYTHON_HOST_PLATFORM': 'linux-i686', 'NIX_BUILD_CORES': '16', 'configureFlags': '', 'CTEST_OUTPUT_ON_FAILURE': '1', 'me>
Command arguments: ['dxc', '-fspv-target-env=vulkan1.1', '-spirv', '-E', 'InitScanExclusiveInt4DLB', '-DAMD_VULKAN', '-DAMD_VULKAN_DXC', '-DAMD_VULKAN_SPV', '-DGPURT_BUILD_RTIP2', '-fvk-use-scalar-layout', '-Od', >
Expected empty output: False
Working directory: /build/amdvlk-src/build/gpurt/src/pipelines/spv/InitScanExclusiveInt4DLB
Stdout:

Stderr:

Failed to compile Vulkan shader config ShaderConfig< Path: RadixSort/ScanExclusiveInt4DLB.hlsl, EntryPoint: InitScanExclusiveInt4DLB, OutputName: None, BaseLogicalId: None, RootSignaturePath: None, Defines: None, >
Launching threads for raytracing shader compilation...
Raytracing shader compilation completed with no errors.
Launching threads for raytracing shader compilation...
```
