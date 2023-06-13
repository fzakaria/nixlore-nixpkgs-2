From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs instead of 'then {}'
Date: Tue, 13 Jun 2023 20:59:55 +0000
Message-ID: <235924.c1590018028@nixpkgs.nixlore.dev>
In-Reply-To: <235924@nixpkgs.nixlore.dev>
References: <235924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235924#issuecomment-1590018028
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaand again - broke evaluation and [is blocking channels](https://hydra.nixos.org/build/224144696).
```
$ nix eval -f. lispPackages.clsql.outPath
error: 'tail' called on an empty list
[...]
```
