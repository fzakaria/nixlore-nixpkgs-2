From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.11.2 -> 8.11.3
Date: Sun, 22 Aug 2021 05:40:08 +0000
Message-ID: <135130.c903216864@nixpkgs.nixlore.dev>
In-Reply-To: <135130@nixpkgs.nixlore.dev>
References: <135130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135130#issuecomment-903216864
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135130` at 556a8fd8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- photoflow <https://gist.github.com/1c566dbd6209d5c4cecaa750aed4bbfa>

  9 packages built successfully:

- imgproxy
- joplin
- nip2
- python38Packages.pyvips
- python39Packages.pyvips
- rubyPackages.ruby-vips (rubyPackages_2_7.ruby-vips)
- rubyPackages_2_6.ruby-vips
- rubyPackages_3_0.ruby-vips
- vips

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/graphics/vips/default.nix:22:3:
```
   |
22 | , fetchpatch
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135130` at 556a8fd8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- photoflow

  9 packages failed to build:

- imgproxy <https://gist.github.com/075cca937a264e57f9e2a227cbad1b6a>
- joplin <https://gist.github.com/fffa14fe2f3a92d65f87ebe34230f77d>
- nip2 <https://gist.github.com/5bb62cf07750ae403482874cfd5196cd>
- python38Packages.pyvips <https://gist.github.com/37a979828ebf0547a022e44cf636954c>
- python39Packages.pyvips <https://gist.github.com/0acdb875488a0f66a748bedc489dc062>
- rubyPackages.ruby-vips <https://gist.github.com/50db5115eebeca28712e554c989532e8> (rubyPackages_2_7.ruby-vips)
- rubyPackages_2_6.ruby-vips <https://gist.github.com/eedf1110bb3d1b8637a86e3845bf6d7c>
- rubyPackages_3_0.ruby-vips <https://gist.github.com/4fbccf6f58468b86521c56b285fd5bb1>
- vips <https://gist.github.com/92b695ef601b930b8267bcc8bd572abd>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
