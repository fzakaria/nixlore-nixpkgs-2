From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: libiscsi support
Date: Sun, 17 Jan 2021 18:21:02 +0000
Message-ID: <95274.c761856438@nixpkgs.nixlore.dev>
In-Reply-To: <95274@nixpkgs.nixlore.dev>
References: <95274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95274#issuecomment-761856438
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
> If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.
> 
> Result of `nixpkgs-review pr 95274` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
>  2 packages marked as broken and skipped:
>  1 package blacklisted:
> 14 packages failed to build and are new build failures:
>  34 packages built:
> The following issues got detected with the above build packages.
> Please fix at least the ones listed with your changed packages:
> 
> virtualboxHeadless:

[aqemu](https://hydra.nixos.org/eval/1642710?filter=aqemu&compare=1642471&full=#tabs-still-fail) and [virtualbox](https://hydra.nixos.org/eval/1642710?filter=virtualbox&compare=1642471&full=#tabs-still-fail) packages are already broken on master and unrelated to this change.
