From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.2.8 -> 1.3.4
Date: Sat, 08 Jul 2023 10:06:56 +0000
Message-ID: <242178.c1627041813@nixpkgs.nixlore.dev>
In-Reply-To: <242178@nixpkgs.nixlore.dev>
References: <242178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242178#issuecomment-1627041813
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/nrvjhwjxfx8akpp250q43kaqg27ysbji-vencord-1.3.4-npm-deps.drv':
         specified: sha256-m+hczXog03Gz81CP/blkRJPaTrEhmLQFvVtOfWKYQL4=
            got:    sha256-HJK88z4Gs8mqd28zKrsTtk34VcRqIyb6aURbvRZLN0I=
error: 1 dependencies of derivation '/nix/store/kbzliddq7mijbjqwrgdpmdw65n7gd3fh-vencord-1.3.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g1rc3zfgnwdh3a3hh7r6yrh7y6vg7hzz-discord-canary-0.0.162.drv' failed to build
```

`npmDepsHash` needs to be updated as well :O
