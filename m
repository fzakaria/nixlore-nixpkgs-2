From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zulu{13-20}: init; zulu11: 11.62.17 -> 11.66.15; zulu8: 8.68.0.19 -> 8.72.0.17
Date: Thu, 14 Sep 2023 03:11:38 +0000
Message-ID: <250144.c1718698815@nixpkgs.nixlore.dev>
In-Reply-To: <250144@nixpkgs.nixlore.dev>
References: <250144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250144#issuecomment-1718698815
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, for what it's worth, I kicked the tires on this on a m2 MacBook and got
```
nix run 'github:pokon548/nixpkgs?ref=add-zulu#zulu'
error: hash mismatch in fixed-output derivation '/nix/store/9gg47izq16yw039jxyrl9d299rws7qsy-zulu20.32.11-ca-jdk20.0.2-macosx_aarch64.tar.gz.drv':
         specified: sha256-lJ5FabM1uQnqZgwtFfcRt/mHMz+4UwnvlifcdOmlbJs=
            got:    sha256-15uNZ6uMfSASV3QU2q2oA/jBk2PCHOfSjn1GY7/7qIY=
error: 1 dependencies of derivation '/nix/store/g1v4rplkgf6wn8ikf81wm522qqn50g61-zulu-20.32.11.drv' failed to build
```
```
❯ nix run 'github:pokon548/nixpkgs?ref=add-zulu#zulu19'
Usage: java [options] <mainclass> [args...] 
```
So zulu20 isn't working, 19 is, and I didn't try the rest
