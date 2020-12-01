From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 201911 -> 202011
Date: Tue, 01 Dec 2020 16:57:40 +0000
Message-ID: <105582.c736682096@nixpkgs.nixlore.dev>
In-Reply-To: <105582@nixpkgs.nixlore.dev>
References: <105582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105582#issuecomment-736682096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105582` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- OVMF-CSM

  2 packages failed to build:

- OVMF
- OVMF-secureBoot

  1 package built:

- edk2

OVMF*:
```
clang-9: error: argument unused during compilation: '-nostdlibinc' [-Werror,-Wunused-command-line-argument]
clang-9: error: argument unused during compilation: '-nostdlibinc' [-Werror,-Wunused-command-line-argument]
make: *** [GNUmakefile:346: /private/tmp/nix-build-OVMF-202011.drv-0/edk2/Build/OvmfX64/RELEASE_CLANGPDB/X64/MdePkg/Library/BasePerformanceLibNull/BasePerformanceLibNull/OUTPUT/PerformanceLib.obj] Error 1
make: *** [GNUmakefile:346: /private/tmp/nix-build-OVMF-202011.drv-0/edk2/Build/OvmfX64/RELEASE_CLANGPDB/X64/MdePkg/Library/UefiDriverEntryPoint/UefiDriverEntryPoint/OUTPUT/DriverEntryPoint.obj] Error 1
clang-9: error: argument unused during compilation: '-nostdlibinc' [-Werror,-Wunused-command-line-argument]


build.py...
 : error 7000: Failed to execute command
        make tbuild [/private/tmp/nix-build-OVMF-202011.drv-0/edk2/Build/OvmfX64/RELEASE_CLANGPDB/X64/MdePkg/Library/BasePerformanceLibNull/BasePerformanceLibNull]


build.py...
 : error 7000: Failed to execute command
        make tbuild [/private/tmp/nix-build-OVMF-202011.drv-0/edk2/Build/OvmfX64/RELEASE_CLANGPDB/X64/MdeModulePkg/Library/UefiBootManagerLib/UefiBootManagerLib]


build.py...
 : error 7000: Failed to execute command
        make tbuild [/private/tmp/nix-build-OVMF-202011.drv-0/edk2/Build/OvmfX64/RELEASE_CLANGPDB/X64/MdePkg/Library/UefiDriverEntryPoint/UefiDriverEntryPoint]


build.py...
 : error 7000: Failed to execute command
        make tbuild [/private/tmp/nix-build-OVMF-202011.drv-0/edk2/Build/OvmfX64/RELEASE_CLANGPDB/X64/MdePkg/Library/BasePeCoffGetEntryPointLib/BasePeCoffGetEntryPointLib]


build.py...
 : error 7000: Failed to execute command
        make tbuild [/private/tmp/nix-build-OVMF-202011.drv-0/edk2/Build/OvmfX64/RELEASE_CLANGPDB/X64/MdePkg/Library/DxeServicesTableLib/DxeServicesTableLib]


build.py...
 : error F002: Failed to build module
        /private/tmp/nix-build-OVMF-202011.drv-0/edk2/MdePkg/Library/BasePerformanceLibNull/BasePerformanceLibNull.inf [X64, CLANGPDB, RELEASE]

- Failed -
Build end time: 16:18:52, Dec.01 2020
Build total time: 00:00:10
```
