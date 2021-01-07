From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gauche:_0.9.9_=E2=86=92_0.9.10?=
Date: Thu, 07 Jan 2021 20:48:00 +0000
Message-ID: <106679.c756374960@nixpkgs.nixlore.dev>
In-Reply-To: <106679@nixpkgs.nixlore.dev>
References: <106679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106679#issuecomment-756374960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 106679` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- gauche: log was empty

1 package built:

- gaucheBootstrap
```
hash mismatch in fixed-output derivation '/nix/store/jhknprva2hmv0svdvnzrz4hgi4k6xm75-source':
  wanted: sha256:1lnfhywj3p3708qxsjqr6qp0dw68fx5lvj1djbsrd213w59p1v51
    got:    sha256:0ki1w7sa10ivmg51sqjskby0gsznb0d3738nz80x589033km5hmb
```
