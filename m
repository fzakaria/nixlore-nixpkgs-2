From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccextractor: enable ocr and hardsub support
Date: Thu, 29 Jul 2021 01:31:29 +0000
Message-ID: <131849.c888730231@nixpkgs.nixlore.dev>
In-Reply-To: <131849@nixpkgs.nixlore.dev>
References: <131849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131849#issuecomment-888730231
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131849` at e0ff2d02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ccextractor

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/ccextractor/default.nix:58:5:
```
   |
58 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `lepton`.
Near pkgs/applications/video/ccextractor/default.nix:12:3:
```
   |
12 | , lepton
   |   ^
```
--------

Result of `nixpkgs-review pr 131849` at e0ff2d02 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ccextractor <https://gist.github.com/a83285b2b3bfc4652da1938531d584e5>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
