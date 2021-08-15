From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.10.6 -> 8.11.2
Date: Sun, 15 Aug 2021 01:22:58 +0000
Message-ID: <134040.c898980052@nixpkgs.nixlore.dev>
In-Reply-To: <134040@nixpkgs.nixlore.dev>
References: <134040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134040#issuecomment-898980052
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134040` at b2e12b58 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- photoflow

  1 package failed to build:

- imgproxy <https://gist.github.com/8346e801ab95342c671910ac7d2f0489>

  8 packages built successfully:

- joplin
- nip2
- python38Packages.pyvips
- python39Packages.pyvips
- rubyPackages.ruby-vips (rubyPackages_2_7.ruby-vips)
- rubyPackages_2_6.ruby-vips
- rubyPackages_3_0.ruby-vips
- vips

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134040` at b2e12b58 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- photoflow <https://gist.github.com/898877adb0c0eb48094fb85668eedb05>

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
