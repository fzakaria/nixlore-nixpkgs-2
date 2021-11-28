From: "soulomoon" <soulomoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sun, 28 Nov 2021 04:41:05 +0000
Message-ID: <127902.c980839154@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-980839154
X-GitHub-Login: soulomoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why is it compiled with ugly old llvm6?
> 
> I get this exact error with compiler-rt-libc-9.0.1. [srid/haskell-template#1 (comment)](https://github.com/srid/haskell-template/issues/1#issuecomment-979513860)

compiler-rt{5,6,7,8,9,10} are marked broken in  aarch64-darwin, 
[broken](https://github.com/NixOS/nixpkgs/commit/91578ff6f8ce06f5213c48885517c8d1fc6dc489#diff-e39f2184a9619484269f6c4e83cad564d956e26513dc3bebfca1c9aed2a3ccbd)
