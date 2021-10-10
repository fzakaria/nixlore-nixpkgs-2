From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python minor package set update
Date: Sun, 10 Oct 2021 03:54:05 +0000
Message-ID: <141037.c939401363@nixpkgs.nixlore.dev>
In-Reply-To: <141037@nixpkgs.nixlore.dev>
References: <141037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141037#issuecomment-939401363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.fido2 test breakage bisected to
```
5b4e909b939f15312a7f1a12ede17cc7a457dd55 is the first bad commit
commit 5b4e909b939f15312a7f1a12ede17cc7a457dd55
Author: Phillip Cloud <417981+cpcloud@users.noreply.github.com>
Date:   Thu Sep 30 07:20:37 2021 -0400

    python3Packages.cryptography: 3.4.8 -> 35.0.0

 pkgs/development/python-modules/cryptography/default.nix | 6 +++---
 pkgs/development/python-modules/cryptography/vectors.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
```
https://github.com/NixOS/nixpkgs/pull/140024#issuecomment-939403187
