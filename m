From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdate: 0.10.2 -> 0.10.3
Date: Sun, 06 Jun 2021 15:02:44 +0000
Message-ID: <125944.c855413161@nixpkgs.nixlore.dev>
In-Reply-To: <125944@nixpkgs.nixlore.dev>
References: <125944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125944#issuecomment-855413161
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125944` at 20d8f45a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.hdate
- python39Packages.hdate

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '^2020.5' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/hdate/default.nix:48:0:
```
   |
48 |     description = "Python module for Jewish/Hebrew date and Zmanim";
   | ^
```
