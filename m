From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.python-gitlab: 2.10.0 -> 2.10.1
Date: Sun, 29 Aug 2021 05:19:00 +0000
Message-ID: <136074.c907731253@nixpkgs.nixlore.dev>
In-Reply-To: <136074@nixpkgs.nixlore.dev>
References: <136074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136074#issuecomment-907731253
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136074` at 58ec130d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.criticality-score
- python38Packages.python-gitlab
- python39Packages.criticality-score
- python39Packages.python-gitlab

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/python-gitlab/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 136074` at 58ec130d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.criticality-score
- python38Packages.python-gitlab
- python39Packages.criticality-score
- python39Packages.python-gitlab

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/python-gitlab/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
