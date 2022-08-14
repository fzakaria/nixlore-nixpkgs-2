From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nfs-utils is out of date (and not trivial [for me] to upgrade)
Date: Sun, 14 Aug 2022 23:36:46 +0000
Message-ID: <186734.c1214474199@nixpkgs.nixlore.dev>
In-Reply-To: <186734@nixpkgs.nixlore.dev>
References: <186734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186734#issuecomment-1214474199
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That current attempt results in:
```
❯ nix build ~/code/nixpkgs/cmpkgs#legacyPackages.x86_64-linux.nfs-utils --keep-failed
warning: Git tree '/home/cole/code/nixpkgs/cmpkgs' is dirty
note: keeping build directory '/tmp/nix-build-nfs-utils-2.6.2.drv-3'
error: output '/nix/store/a27s88i3xxa5bg5dmwnkqjzn32fciwic-nfs-utils-2.6.2' is not allowed to refer to the following paths:
         /nix/store/71whm2bi9cyc2kii17pxi6rn32cjqpn2-libkrb5-1.20-dev                                                           
```
