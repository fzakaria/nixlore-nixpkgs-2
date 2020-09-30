From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skein: mark broken, maven repo unstable
Date: Wed, 30 Sep 2020 04:05:32 +0000
Message-ID: <99030.c701144167@nixpkgs.nixlore.dev>
In-Reply-To: <99030@nixpkgs.nixlore.dev>
References: <99030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99030#issuecomment-701144167
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

continuing to be painful

```
hash mismatch in fixed-output derivation '/nix/store/84ndrg69faaffkqjfrs4dc5332y6i6c3-skein-0.8.0-maven-repo':
  wanted: sha256:12f0q3444qw6y4f6qsa9540a0fz4cgi844zzi8z1phqn3k4dnl6v
  got:    sha256:0291y74748cxh8q0l55j08fvc91gxmf94qfy105w7vh84gpbww1i
cannot build derivation '/nix/store/k9mzm4x02p443s6favbd0isy83a80scy-skein-0.8.0.jar.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7b07al1qh1dx75ggl9m1w650l9yqykiw-python3.7-skein-0.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gxkj4b606c6pqb97zvdzlvxby8ijdlx1-python3.8-skein-0.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v20fap9yd5ck49nb5s0gpbqiac5kx0c8-env.drv': 2 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/v20fap9yd5ck49nb5s0gpbqiac5kx0c8-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/99124
1 package marked as broken and skipped:
ihaskell

2 packages failed to build:
python37Packages.skein python38Packages.skein

8 packages built:
python37Packages.ansible-kernel python37Packages.jupyter python37Packages.jupyter_console python37Packages.vega python38Packages.ansible-kernel python38Packages.jupyter python38Packages.jupyter_console python38Packages.vega
```
