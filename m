From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET workloads fail to install
Date: Tue, 13 May 2025 15:05:23 +0000
Message-ID: <226107.c2876904241@nixpkgs.nixlore.dev>
In-Reply-To: <226107@nixpkgs.nixlore.dev>
References: <226107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226107#issuecomment-2876904241
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oatberry something changed, your fix worked for a little while, but now I'm no longer able to install android workload. It is not even listed in the search.

```console
$ dotnet workload search

Workload ID                 Description
----------------------------------------------------------------------------
aspire                      .NET Aspire SDK
wasi-experimental           workloads/wasi-experimental/description
wasi-experimental-net8      workloads/wasi-experimental-net8/description
wasm-experimental           .NET WebAssembly experimental tooling
wasm-experimental-net7      .NET WebAssembly experimental tooling for net7.0
wasm-experimental-net8      .NET WebAssembly experimental tooling for net8.0
wasm-tools                  .NET WebAssembly build tools
wasm-tools-net6             .NET WebAssembly build tools for net6.0
wasm-tools-net7             .NET WebAssembly build tools for net7.0
wasm-tools-net8             .NET WebAssembly build tools for net8.0

$ dotnet --info
.NET SDK:
 Version:           9.0.105
 Commit:            b7deac6d42
 Workload version:  9.0.100-manifests.3b27a542
 MSBuild version:   17.12.32+b7deac6d4

Runtime Environment:
 OS Name:     nixos
 OS Version:  25.05
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/hzdqc45clz93vdrhwmdd87zc92r2bwwc-dotnet-sdk-9.0.105/share/dotnet/sdk/9.0.105/

.NET workloads installed:
 [wasi-experimental]
   Installation Source: SDK 9.0.100
   Manifest Version:    9.0.4/9.0.100
   Manifest Path:       /nix/store/rldjjlk1fywl0y19vl567jrmj3v2j6pn-dotnet-combined/share/dotnet/sdk-manifests/9.0.100/microsoft.net.workload.mono.toolchain.current/9.0.4/WorkloadManifest.json
   Install Type:        FileBased

Configured to use loose manifests when installing new manifests.

Host:
  Version:      9.0.4
  Architecture: x64
  Commit:       b7deac6d42

.NET SDKs installed:
  8.0.115 [/nix/store/rldjjlk1fywl0y19vl567jrmj3v2j6pn-dotnet-combined/share/dotnet/sdk]
  9.0.105 [/nix/store/rldjjlk1fywl0y19vl567jrmj3v2j6pn-dotnet-combined/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 8.0.15 [/nix/store/rldjjlk1fywl0y19vl567jrmj3v2j6pn-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 9.0.4 [/nix/store/rldjjlk1fywl0y19vl567jrmj3v2j6pn-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 8.0.15 [/nix/store/rldjjlk1fywl0y19vl567jrmj3v2j6pn-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 9.0.4 [/nix/store/rldjjlk1fywl0y19vl567jrmj3v2j6pn-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  DOTNET_ROOT       [/nix/store/681ch41kmvr61nkr57rlsy9zw16aa3if-dotnet-wrapped-combined/share/dotnet]

global.json file:
  /home/a/projects/openstrava/global.json

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
```
