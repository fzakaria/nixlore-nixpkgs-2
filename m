From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage/mkYarnModules has no documentation
Date: Mon, 07 Feb 2022 21:35:58 +0000
Message-ID: <95821.c1031952054@nixpkgs.nixlore.dev>
In-Reply-To: <95821@nixpkgs.nixlore.dev>
References: <95821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95821#issuecomment-1031952054
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, there's no documentation for `mkYarnWorkspace`. It would also seem that workspace configuration with objects isn't supported.

Yeah, its broken too.
```
error: value is a set while a list was expected

       at /nix/store/mihiym1pvr3p2nkk8l8iijbab6j1zf63-source/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:193:20:

          192|
          193|     packagePaths = lib.concatMap (expandGlob src) packageGlobs;
             |                    ^
          194|
```
