From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 01:35:09 +0000
Message-ID: <113247.c779527323@nixpkgs.nixlore.dev>
In-Reply-To: <113247@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#issuecomment-779527323
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113247` at 6763803a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python37Packages.python-engineio_3 <https://gist.github.com/bbb36e6c0e44975d13664b4b21518694>
- python37Packages.python-socketio_4 <https://gist.github.com/976b0d076e53460497c5d6233bacbb08>
- python38Packages.python-engineio_3 <https://gist.github.com/d381655e5467e183b0dec14db7e41453>
- python38Packages.python-socketio_4 <https://gist.github.com/8660222cc3d0609ab98376727ea9c4c5>
- python39Packages.python-engineio_3 <https://gist.github.com/ac64ba7d98c4c37bc982c31b9dab1add>
- python39Packages.python-socketio_4 <https://gist.github.com/abe4d88d78479b338b8b66a4ed98f21b>

  1 suggestion:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/python-engineio/3.nix:10:3:
```
   |
10 | , six
   |   ^
```
