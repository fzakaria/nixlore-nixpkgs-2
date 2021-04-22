From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.11 -> 7.0.1
Date: Thu, 22 Apr 2021 02:32:31 +0000
Message-ID: <120130.c824494008@nixpkgs.nixlore.dev>
In-Reply-To: <120130@nixpkgs.nixlore.dev>
References: <120130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120130#issuecomment-824494008
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120130` at 4fb499f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ace
- yarp

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/ace/default.nix:21:3:
```
   |
21 |   patchPhase = ''substituteInPlace ./MPC/prj_install.pl \
   |   ^
```
--------

Result of `nixpkgs-review pr 120130` at 4fb499f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ace
- yarp
