From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Sat, 19 Aug 2023 20:50:13 +0000
Message-ID: <246577.c1685110130@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1685110130
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against current master and applied relevant fixes for llvmPackages_15, which allows them to build. `pkgsLLVM.hello` also builds. However I'm not able to build `pkgsLLVM.nix` (with the overlay) because I get:
```
       > x86_64-unknown-linux-gnu-ld: error: unable to find library -l
```
I haven't yet dug into this further, but I would prefer not to hold up landing this; those other issues can be found and fixed by others wanting to experiment with this toolchain.

I haven't yet looked at llvmPackages_git.
