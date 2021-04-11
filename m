From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hass-nabucasa: 0.42.0 -> 0.43.0
Date: Sun, 11 Apr 2021 09:08:22 +0000
Message-ID: <119109.c817275022@nixpkgs.nixlore.dev>
In-Reply-To: <119109@nixpkgs.nixlore.dev>
References: <119109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119109#issuecomment-817275022
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119109` at 5e8e9f0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  4 packages built successfully:

- python38Packages.hass-nabucasa
- python38Packages.pycognito
- python39Packages.hass-nabucasa
- python39Packages.pycognito

  1 suggestion:

- warning: unused-argument

Unused argument: `cryptography`.
Near pkgs/development/python-modules/pycognito/default.nix:4:3:
```
  |
4 | , cryptography
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119109` at 5e8e9f0e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- home-assistant
- python38Packages.hass-nabucasa
- python38Packages.pycognito
- python39Packages.hass-nabucasa
- python39Packages.pycognito

  1 suggestion:

- warning: unused-argument

Unused argument: `cryptography`.
Near pkgs/development/python-modules/pycognito/default.nix:4:3:
```
  |
4 | , cryptography
  |   ^
```
