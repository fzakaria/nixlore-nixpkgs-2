From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maestral-gui: 1.4.6 -> 1.4.8
Date: Sun, 22 Aug 2021 16:04:30 +0000
Message-ID: <135258.c903291208@nixpkgs.nixlore.dev>
In-Reply-To: <135258@nixpkgs.nixlore.dev>
References: <135258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135258#issuecomment-903291208
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135258` at 5315bb16 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- maestral (python39Packages.maestral)
- maestral-gui
- python38Packages.desktop-notifier
- python38Packages.maestral
- python39Packages.desktop-notifier

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/maestral/default.nix:51:0:
```
   |
51 |     description = "Open-source Dropbox client for macOS and Linux";
   | ^
```
--------

Result of `nixpkgs-review pr 135258` at 51a14e33 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- maestral (python39Packages.maestral)
- maestral-gui
- python38Packages.desktop-notifier
- python38Packages.maestral
- python39Packages.desktop-notifier
