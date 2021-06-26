From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycritty: init at 0.3.5
Date: Sat, 26 Jun 2021 07:26:42 +0000
Message-ID: <128166.c868961941@nixpkgs.nixlore.dev>
In-Reply-To: <128166@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166#issuecomment-868961941
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128166` at c6632b3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pycritty (python38Packages.pycritty)
- python39Packages.pycritty

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pycritty/default.nix:26:0:
```
   |
26 |     description = "A CLI tool for changing your alacritty configuration on the fly.";
   | ^
```
--------

Result of `nixpkgs-review pr 128166` at 0b99ed93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pycritty (python38Packages.pycritty)
- python39Packages.pycritty
