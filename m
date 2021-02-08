From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.gtts: 2.2.1 -> 2.2.2
Date: Mon, 08 Feb 2021 11:47:44 +0000
Message-ID: <112380.c775088364@nixpkgs.nixlore.dev>
In-Reply-To: <112380@nixpkgs.nixlore.dev>
References: <112380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112380#issuecomment-775088364
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112380` at ede8ff5e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mnemosyne

  2 packages built:

- python37Packages.gtts <https://gist.github.com/65b4851d0fc26b938f6ee5ef34c9c3ec>
- python38Packages.gtts <https://gist.github.com/da6589ee9b8998b512e17fbf725f61ac>

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/gtts/default.nix:41:3:
```
   |
41 |   checkPhase = ''
   |   ^
```
