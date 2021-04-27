From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pynndescent: 0.5.1 -> 0.5.2; python3Packages.umap-learn: 0.5.0 -> 0.5.1
Date: Tue, 27 Apr 2021 02:53:51 +0000
Message-ID: <120806.c827275770@nixpkgs.nixlore.dev>
In-Reply-To: <120806@nixpkgs.nixlore.dev>
References: <120806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120806#issuecomment-827275770
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120806` at 2e68c0ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.scikit-tda <https://gist.github.com/0b6692dedf4f6eeb5bdefae1bac38ddb>

  1 package skipped due to time constraints:

- tts

  2 packages built successfully:

- python38Packages.pynndescent
- python38Packages.umap-learn

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pynndescent/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120806` at 2e68c0ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.scikit-tda <https://gist.github.com/a67dff5baeba9be92fa02d212f72bacc>

  1 package skipped due to time constraints:

- tts

  2 packages built successfully:

- python38Packages.pynndescent
- python38Packages.umap-learn

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pynndescent/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
