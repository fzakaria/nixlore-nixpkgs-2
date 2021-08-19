From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.simple-salesforce: 1.11.2 -> 1.11.3
Date: Thu, 19 Aug 2021 01:08:53 +0000
Message-ID: <134699.c901531740@nixpkgs.nixlore.dev>
In-Reply-To: <134699@nixpkgs.nixlore.dev>
References: <134699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134699#issuecomment-901531740
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134699` at 45ae7294 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.simple-salesforce
- python39Packages.simple-salesforce

  2 suggestions:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:7:3:
```
  |
7 | , isPy27
  |   ^
```
- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:6:3:
```
  |
6 | , mock
  |   ^
```
--------

Result of `nixpkgs-review pr 134699` at 45ae7294 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.simple-salesforce
- python39Packages.simple-salesforce

  2 suggestions:

- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:6:3:
```
  |
6 | , mock
  |   ^
```
- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/simple-salesforce/default.nix:7:3:
```
  |
7 | , isPy27
  |   ^
```
