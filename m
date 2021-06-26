From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync to 1.0.3
Date: Sat, 26 Jun 2021 15:08:36 +0000
Message-ID: <128203.c869016138@nixpkgs.nixlore.dev>
In-Reply-To: <128203@nixpkgs.nixlore.dev>
References: <128203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128203#issuecomment-869016138
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128203` at 0218d454 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- ledger-autosync
- python38Packages.ofxclient
- python38Packages.ofxparse
- python39Packages.ofxclient
- python39Packages.ofxparse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ofxparse/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 128203` at fe090d4c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- ledger-autosync
- python38Packages.ofxclient
- python38Packages.ofxparse
- python39Packages.ofxclient
- python39Packages.ofxparse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ofxparse/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
