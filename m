From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Wed, 12 May 2021 20:11:27 +0000
Message-ID: <111487.c840065508@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#issuecomment-840065508
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the right place to ask about this regression?  ([link](https://hydra.nixos.org/build/142679804/nixlog/3/tail))
```
ld: error: cannot open /nix/store/*-clang-wrapper-10.0.1/resource-root/lib/linux/libclang_rt.builtins-x86_64.a
```
