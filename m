From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_7.libcxxabi: fix build with gcc
Date: Tue, 09 Nov 2021 02:27:40 +0000
Message-ID: <144935.c963756056@nixpkgs.nixlore.dev>
In-Reply-To: <144935@nixpkgs.nixlore.dev>
References: <144935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144935#issuecomment-963756056
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144935` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- clang-sierraHack
- clang-sierraHack-stdenv
- darwin.autoSignDarwinBinariesHook
- darwin.binutils
- darwin.binutils-unwrapped
- darwin.binutilsNoLibc
- darwin.cctools
- darwin.maloader
- darwin.signingUtils
- jucipp
- macdylibbundler

  11 packages failed to build:

- citrix_workspace (citrix_workspace_21_09_0)
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0
- citrix_workspace_21_01_0
- citrix_workspace_21_03_0
- citrix_workspace_21_06_0
- citrix_workspace_21_08_0
- snapdragon-profiler

  25 packages built:

- aether
- apksigcopier
- apksigner
- apktool
- diffoscope
- discord
- discord-canary
- discord-ptb
- edgetpu-compiler
- fdroidserver
- gitter
- irods
- irods-icommands
- libcxx (llvmPackages.libcxx ,llvmPackages_7.libcxx)
- libcxxStdenv (llvmPackages.libcxxStdenv ,llvmPackages_7.libcxxStdenv)
- libcxxabi (llvmPackages.libcxxabi ,llvmPackages_7.libcxxabi)
- llvmPackages.clangUseLLVM (llvmPackages_7.clangUseLLVM)
- llvmPackages.libcxxClang (llvmPackages_7.libcxxClang)
- premid
- python38Packages.pygccxml
- python39Packages.pygccxml
- sbt-with-scala-native
- teamspeak_client
- tests.cc-wrapper-libcxx (tests.cc-wrapper-libcxx-7)
- upwork
