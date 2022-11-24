From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powershell: 7.2.4 -> 7.3.0
Date: Thu, 24 Nov 2022 21:08:34 +0000
Message-ID: <202733.c1326835768@nixpkgs.nixlore.dev>
In-Reply-To: <202733@nixpkgs.nixlore.dev>
References: <202733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202733#issuecomment-1326835768
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202733` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- powershell
```
error: hash mismatch in fixed-output derivation '/nix/store/w08j1m0kfb1kl688hnhjz2q0hpcxrkzj-source.drv':
         specified: sha256-Gu8sYzFv/IYZCQk0zlzD+URyWmaz4qjpbPbtvOycsuA=
            got:    sha256-Nt8dDGFMryt578FyWgGlqk8vv1rJfBH7c5Bx2Rk3Xp4=
error: 1 dependencies of derivation '/nix/store/5mwiic4fjxbw2kccvy0kmh1crxw3s4fr-powershell-7.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d1al58w3l1z05hb636p5p3r2f9viqnxb-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/202733

1 package failed to build:
powershell
```
