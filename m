From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Tue, 22 Jun 2021 00:27:06 +0000
Message-ID: <101651.c865433384@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-865433384
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding what is present in [my binary cache](https://app.cachix.org/cache/unmatched), here is [the entire closure](https://github.com/zhaofengli/unmatched-nixos/blob/master/binary-cache/world.nix) that I'm pushing to it. It includes everything in a minimal installer image, the Sway desktop environment, as well as other fun things (e.g., SuperTuxKart). The binaries are built against [my riscv-cached branch](https://github.com/zhaofengli/nixpkgs/tree/riscv-cached).

```
substituters = https://cache.nixos.org https://unmatched.cachix.org
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= unmatched.cachix.org-1:F8TWIP/hA2808FDABsayBCFjrmrz296+5CQaysosTTc=
```
