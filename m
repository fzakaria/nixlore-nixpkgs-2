From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hepmc3: 3.2.3 -> 3.2.4
Date: Sun, 11 Jul 2021 09:38:43 +0000
Message-ID: <129918.c877770230@nixpkgs.nixlore.dev>
In-Reply-To: <129918@nixpkgs.nixlore.dev>
References: <129918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129918#issuecomment-877770230
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129918` at 0f229740 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- hepmc3
- python38Packages.hepmc3
- python39Packages.hepmc3

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/hepmc3/default.nix:44:5:
```
   |
44 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 129918` at 0f229740 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- hepmc3
- python38Packages.hepmc3
- python39Packages.hepmc3
