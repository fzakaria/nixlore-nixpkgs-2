From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 17:25:50 +0000
Message-ID: <187133.c1219747218@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1219747218
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I found them, but decided not to include them. They are mostly used for cross AOT compilation I think - they arent included, when for example building a package for another RID. I therefore decided that they aren't needed and baloon the nix store too much.

The ones I was on the fence about were the following:
- `Microsoft.NETCore.App.Runtime.Mono.LLVM.AOT.*`
- `Microsoft.NETCore.App.Runtime.Mono.LLVM.*`
- `runtime.*.Microsoft.NETCore.ILAsm`
- `runtime.*.Microsoft.NETCore.ILDAsm`
- `runtime.*.runtime.native.System.IO.Ports`

Since they don't really have anything to do with cross compilation.
