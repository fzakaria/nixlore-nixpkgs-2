From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 01:30:15 +0000
Message-ID: <113247.c779526070@nixpkgs.nixlore.dev>
In-Reply-To: <113247@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#issuecomment-779526070
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113247` at 6763803a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python37Packages.python-engineio_3 <https://gist.github.com/1722e45b1dc5ec2866f0b2b9a6098d02>
- python37Packages.python-socketio_4 <https://gist.github.com/a800b01e44f431072b859dba46738294>
- python38Packages.python-engineio_3 <https://gist.github.com/6b73d48a4b1c787ee26a9bf1fd4a70f8>
- python38Packages.python-socketio_4 <https://gist.github.com/82fec094431488778a6a0eb110c5bf9b>
- python39Packages.python-engineio_3 <https://gist.github.com/a8bb1442fd6c46cb37b48be31a332a16>
- python39Packages.python-socketio_4 <https://gist.github.com/cabb6859841179ea2b119baca5512129>

  1 suggestion:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/python-engineio/3.nix:10:3:
```
   |
10 | , six
   |   ^
```
