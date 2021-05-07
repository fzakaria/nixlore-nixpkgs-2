From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.atlassian-python-api: switch to fetching from GitHub
Date: Fri, 07 May 2021 20:32:27 +0000
Message-ID: <122094.c834756289@nixpkgs.nixlore.dev>
In-Reply-To: <122094@nixpkgs.nixlore.dev>
References: <122094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122094#issuecomment-834756289
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122094` at 6ca76b46 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.atlassian-python-api
- python39Packages.atlassian-python-api

  5 suggestions:

- warning: unused-argument

Unused argument: `chardet`.
Near pkgs/development/python-modules/atlassian-python-api/default.nix:6:3:
```
  |
6 | , chardet
  |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/atlassian-python-api/default.nix:4:3:
```
  |
4 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `certifi`.
Near pkgs/development/python-modules/atlassian-python-api/default.nix:5:3:
```
  |
5 | , certifi
  |   ^
```
- warning: unused-argument

Unused argument: `idna`.
Near pkgs/development/python-modules/atlassian-python-api/default.nix:8:3:
```
  |
8 | , idna
  |   ^
```
- warning: unused-argument

Unused argument: `urllib3`.
Near pkgs/development/python-modules/atlassian-python-api/default.nix:13:3:
```
   |
13 | , urllib3
   |   ^
```
--------

Result of `nixpkgs-review pr 122094` at 6eae633d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.atlassian-python-api
- python39Packages.atlassian-python-api
