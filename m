From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: 0.14.3 -> 1.1.0
Date: Sat, 03 Jul 2021 23:16:12 +0000
Message-ID: <129160.c873483045@nixpkgs.nixlore.dev>
In-Reply-To: <129160@nixpkgs.nixlore.dev>
References: <129160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129160#issuecomment-873483045
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129160` at 4a30247b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- detect-secrets
- gibberish-detector (python38Packages.gibberish-detector)
- python39Packages.gibberish-detector

  2 suggestions:

- warning: unused-argument

Unused argument: `configparser`.
Near pkgs/development/tools/detect-secrets/default.nix:3:3:
```
  |
3 | , configparser
  |   ^
```
- warning: unused-argument

Unused argument: `future`.
Near pkgs/development/tools/detect-secrets/default.nix:5:3:
```
  |
5 | , future
  |   ^
```
--------

Result of `nixpkgs-review pr 129160` at 4a30247b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- detect-secrets
- gibberish-detector (python38Packages.gibberish-detector)
- python39Packages.gibberish-detector

  2 suggestions:

- warning: unused-argument

Unused argument: `future`.
Near pkgs/development/tools/detect-secrets/default.nix:5:3:
```
  |
5 | , future
  |   ^
```
- warning: unused-argument

Unused argument: `configparser`.
Near pkgs/development/tools/detect-secrets/default.nix:3:3:
```
  |
3 | , configparser
  |   ^
```
