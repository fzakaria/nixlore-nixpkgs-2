From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-matrix: 0.2.0 -> 0.3.0
Date: Sun, 04 Jul 2021 00:10:42 +0000
Message-ID: <129186.c873488393@nixpkgs.nixlore.dev>
In-Reply-To: <129186@nixpkgs.nixlore.dev>
References: <129186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129186#issuecomment-873488393
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129186` at f4336e48 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- weechatScripts.weechat-matrix

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix:80:0:
```
   |
80 |     description = "A Python plugin for Weechat that lets Weechat communicate over the Matrix protocol";
   | ^
```
--------

Result of `nixpkgs-review pr 129186` at f4336e48 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- weechatScripts.weechat-matrix

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix:80:0:
```
   |
80 |     description = "A Python plugin for Weechat that lets Weechat communicate over the Matrix protocol";
   | ^
```
