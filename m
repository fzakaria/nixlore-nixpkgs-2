From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Sat, 07 Aug 2021 08:38:44 +0000
Message-ID: <132633.c894625504@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-894625504
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I explicitly checked was wether matrix-seshat is symlinked to the nix store, i.e. 
```
file /nix/store/c974nhmm92mlii1ppgby9asm3arsvl68-element-desktop-1.7.34/share/element/electron/node_modules/matrix-seshat              file 10:37
/nix/store/c974nhmm92mlii1ppgby9asm3arsvl68-element-desktop-1.7.34/share/element/electron/node_modules/matrix-seshat: symbolic link to /nix/store/0vn022mzwq2kxwg4635681sypvs5ma2q-seshat-node-2.3.0
```
I don't know what else to check, do you have anything in particular in mind?
