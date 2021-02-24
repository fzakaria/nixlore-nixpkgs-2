From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neochat: 1.0.1 -> 1.1.1
Date: Wed, 24 Feb 2021 01:18:52 +0000
Message-ID: <114193.c784660118@nixpkgs.nixlore.dev>
In-Reply-To: <114193@nixpkgs.nixlore.dev>
References: <114193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114193#issuecomment-784660118
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114193` at a254d117 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- neochat <https://gist.github.com/15f2feb6c577e5f9f66578dd5538a39d>
- quaternion <https://gist.github.com/5df7ab11933ce61d98b05173b1bc0c5c>

  2 suggestions:

- warning: unused-argument

Unused argument: `qtbase`.
Near pkgs/applications/networking/instant-messengers/neochat/default.nix:6:3:
```
  |
6 | , qtbase
  |   ^
```
- warning: unused-argument

Unused argument: `qttools`.
Near pkgs/applications/networking/instant-messengers/neochat/default.nix:7:3:
```
  |
7 | , qttools
  |   ^
```
--------

Result of `nixpkgs-review pr 114193` at a254d117 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- libquotient <https://gist.github.com/fed7b6a0ad4e3ff4f389356023f9e1d0>
- neochat <https://gist.github.com/ec7231a2dfce43d9dfdc0c0f86263e36>
- quaternion <https://gist.github.com/95f424635a679cbfdf575bf434d50049>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libquotient/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl21;
   |     ^
```
- warning: unused-argument

Unused argument: `qtbase`.
Near pkgs/applications/networking/instant-messengers/neochat/default.nix:6:3:
```
  |
6 | , qtbase
  |   ^
```
- warning: unused-argument

Unused argument: `qttools`.
Near pkgs/applications/networking/instant-messengers/neochat/default.nix:7:3:
```
  |
7 | , qttools
  |   ^
```
