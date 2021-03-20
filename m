From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sat, 20 Mar 2021 02:13:02 +0000
Message-ID: <116953.c803227282@nixpkgs.nixlore.dev>
In-Reply-To: <116953@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#issuecomment-803227282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116953` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages built:

- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_3_2
- haxe_3_4
- haxe_4_0
- haxe_4_1
- neko

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

haxe:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/haxe/default.nix:107:9:
```
    |
107 |         license = with licenses; [ gpl2 bsd2 /*?*/ ];  # -> docs/license.txt
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
