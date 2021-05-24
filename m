From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-matrix: fix matrix_sso_helper path
Date: Mon, 24 May 2021 15:04:27 +0000
Message-ID: <124265.c847103444@nixpkgs.nixlore.dev>
In-Reply-To: <124265@nixpkgs.nixlore.dev>
References: <124265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124265#issuecomment-847103444
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124265` at f7ccc5f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 124265` at f7ccc5f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
