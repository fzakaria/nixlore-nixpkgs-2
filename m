From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcHEAD: 8.11.20200505 -> 8.11.20200731
Date: Sat, 01 Aug 2020 09:27:24 +0000
Message-ID: <94321.c667502690@nixpkgs.nixlore.dev>
In-Reply-To: <94321@nixpkgs.nixlore.dev>
References: <94321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94321#issuecomment-667502690
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir Thanks for doing this, it will be simpler to follow up on GHC 9.0 after this patch!

@cdepillabout this looks totally reasonable to me.

It appears that the non-gmp builds are wonky on aarch64 too:
```
configuring
/nix/store/iccnwksp0hfffsv3x7qcf73f043b4znq-stdenv-linux/setup: line 106: GhcLibWays: command not found
error: --- Error --- nix-daemon
```
Maybe @domenkozar can comment.
