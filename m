From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adb-shell: 0.3.0 -> 0.3.1
Date: Wed, 17 Feb 2021 11:52:10 +0000
Message-ID: <113393.c780504861@nixpkgs.nixlore.dev>
In-Reply-To: <113393@nixpkgs.nixlore.dev>
References: <113393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113393#issuecomment-780504861
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113393` at 390ab80e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python37Packages.adb-shell <https://gist.github.com/bab249aa0eb83d8a0863a1d2efc61ddf>
- python37Packages.androidtv <https://gist.github.com/0a7026843b5e61e4cdffa1cbe2240d5a>
- python38Packages.adb-shell <https://gist.github.com/e1f13d03a675f4ff94475a0d66b7be14>
- python38Packages.androidtv <https://gist.github.com/6f18523c858ca31f8b64dbf2adbe05df>
- python39Packages.adb-shell <https://gist.github.com/99f2d42c5be5cdced40391ec377b0b88>
- python39Packages.androidtv <https://gist.github.com/14469d819918c2aa05743c9d6eae40d5>

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/adb-shell/default.nix:12:3:
```
   |
12 | , python
   |   ^
```
