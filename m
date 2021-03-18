From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: 2.2.0-rc1 -> 2.2.0-rc2
Date: Thu, 18 Mar 2021 23:01:19 +0000
Message-ID: <116789.c802369063@nixpkgs.nixlore.dev>
In-Reply-To: <116789@nixpkgs.nixlore.dev>
References: <116789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116789#issuecomment-802369063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116789` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- librecad

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

librecad:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/librecad/default.nix:80:5:
```
   |
80 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/misc/librecad/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
