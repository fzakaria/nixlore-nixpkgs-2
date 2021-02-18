From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: init at 0.5.2
Date: Thu, 18 Feb 2021 12:06:31 +0000
Message-ID: <113362.c781297428@nixpkgs.nixlore.dev>
In-Reply-To: <113362@nixpkgs.nixlore.dev>
References: <113362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113362#issuecomment-781297428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113362` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- libtpms
- swtpm

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libtpms:

URI literals are deprecated.
Near pkgs/tools/security/libtpms/default.nix:46:16:
```
   |
46 |     homepage = https://github.com/stefanberger/libtpms;
   |                ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md

swtpm:

URI literals are deprecated.
Near pkgs/tools/security/swtpm/default.nix:71:16:
```
   |
71 |     homepage = https://github.com/stefanberger/swtpm;
   |                ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/swtpm/default.nix:31:5:
```
   |
31 |     ./python-installation.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
