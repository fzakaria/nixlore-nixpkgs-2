From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyavm: 0.9.4 -> 0.9.5
Date: Wed, 14 Jul 2021 23:45:54 +0000
Message-ID: <130230.c880281818@nixpkgs.nixlore.dev>
In-Reply-To: <130230@nixpkgs.nixlore.dev>
References: <130230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130230#issuecomment-880281818
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130230` at 74478cec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.aplpy
- python38Packages.pyavm
- python38Packages.spectral-cube
- python39Packages.aplpy
- python39Packages.pyavm
- python39Packages.spectral-cube

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'auto_use = True' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/pyavm/default.nix:38:0:
```
   |
38 |     description = "Simple pure-python AVM meta-data handling";
   | ^
```
--------

Result of `nixpkgs-review pr 130230` at 74478cec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.aplpy
- python38Packages.pyavm
- python38Packages.spectral-cube
- python39Packages.aplpy
- python39Packages.pyavm
- python39Packages.spectral-cube

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'auto_use = True' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/pyavm/default.nix:38:0:
```
   |
38 |     description = "Simple pure-python AVM meta-data handling";
   | ^
```
