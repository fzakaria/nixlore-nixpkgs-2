From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 16:23:06 +0000
Message-ID: <187133.c1219691436@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1219691436
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The listing I got from nuget.org also had these packages but I'm not sure if we should include them:
>
>
> Long package list
>
> ```
> Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.android-arm
> Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.android-arm64
> Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.android-x64
> Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.android-x86
> Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.browser-wasm
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.android-arm
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.android-arm64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.android-x64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.android-x86
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.browser-wasm
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.ios-arm
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.ios-arm64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.iossimulator-arm64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.iossimulator-x64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.iossimulator-x86
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.maccatalyst-arm64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.maccatalyst-x64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.tvos-arm64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.tvossimulator-arm64
> Microsoft.NETCore.App.Runtime.AOT.osx-x64.Cross.tvossimulator-x64
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-arm
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-arm.Msi.x64
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-arm64
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-arm64.Msi.x64
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-x64
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-x64.Msi.x64
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-x86
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.android-x86.Msi.x64
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.browser-wasm
> Microsoft.NETCore.App.Runtime.AOT.win-x64.Cross.browser-wasm.Msi.x64
> Microsoft.NETCore.App.Runtime.Mono.LLVM.AOT.linux-arm64
> Microsoft.NETCore.App.Runtime.Mono.LLVM.AOT.linux-x64
> Microsoft.NETCore.App.Runtime.Mono.LLVM.AOT.osx-x64
> Microsoft.NETCore.App.Runtime.Mono.LLVM.linux-arm64
> Microsoft.NETCore.App.Runtime.Mono.LLVM.linux-x64
> Microsoft.NETCore.App.Runtime.Mono.LLVM.osx-x64
> Microsoft.NETCore.App.Runtime.win-arm.Msi.arm64
> Microsoft.NETCore.App.Runtime.win-arm.Msi.x64
> Microsoft.NETCore.App.Runtime.win-arm.Msi.x86
> Microsoft.NETCore.App.Runtime.win-arm64.Msi.arm64
> Microsoft.NETCore.App.Runtime.win-arm64.Msi.x64
> Microsoft.NETCore.App.Runtime.win-arm64.Msi.x86
> Microsoft.NETCore.App.Runtime.win-x64.Msi.arm64
> Microsoft.NETCore.App.Runtime.win-x64.Msi.x64
> Microsoft.NETCore.App.Runtime.win-x64.Msi.x86
> Microsoft.NETCore.App.Runtime.win-x86.Msi.arm64
> Microsoft.NETCore.App.Runtime.win-x86.Msi.x64
> Microsoft.NETCore.App.Runtime.win-x86.Msi.x86
> runtime.linux-arm.Microsoft.NETCore.ILAsm
> runtime.linux-arm.Microsoft.NETCore.ILDAsm
> runtime.linux-arm.runtime.native.System.IO.Ports
> runtime.linux-arm64.Microsoft.NETCore.ILAsm
> runtime.linux-arm64.Microsoft.NETCore.ILDAsm
> runtime.linux-arm64.runtime.native.System.IO.Ports
> runtime.linux-musl-arm.Microsoft.NETCore.ILAsm
> runtime.linux-musl-arm.Microsoft.NETCore.ILDAsm
> runtime.linux-musl-arm64.Microsoft.NETCore.ILAsm
> runtime.linux-musl-arm64.Microsoft.NETCore.ILDAsm
> runtime.linux-musl-x64.Microsoft.NETCore.ILAsm
> runtime.linux-musl-x64.Microsoft.NETCore.ILDAsm
> runtime.linux-x64.Microsoft.NETCore.ILAsm
> runtime.linux-x64.Microsoft.NETCore.ILDAsm
> runtime.linux-x64.runtime.native.System.IO.Ports
> runtime.osx-arm64.Microsoft.NETCore.ILAsm
> runtime.osx-arm64.Microsoft.NETCore.ILDAsm
> runtime.osx-arm64.runtime.native.System.IO.Ports
> runtime.osx-x64.Microsoft.NETCore.ILAsm
> runtime.osx-x64.Microsoft.NETCore.ILDAsm
> runtime.osx-x64.runtime.native.System.IO.Ports
> runtime.win-arm.Microsoft.NETCore.ILAsm
> runtime.win-arm.Microsoft.NETCore.ILDAsm
> runtime.win-arm64.Microsoft.DotNet.ILCompiler
> runtime.win-arm64.Microsoft.NETCore.ILAsm
> runtime.win-arm64.Microsoft.NETCore.ILDAsm
> runtime.win-x64.Microsoft.DotNet.ILCompiler
> runtime.win-x64.Microsoft.NETCore.ILAsm
> runtime.win-x64.Microsoft.NETCore.ILDAsm
> runtime.win-x86.Microsoft.NETCore.ILAsm
> runtime.win-x86.Microsoft.NETCore.ILDAsm
> ```
>

Yeah, I found them, but decided not to include them. They are mostly used for cross AOT compilation I think - they arent included, when for example building a package for another RID. I therefore decided that they aren't needed and baloon the nix store too much.
