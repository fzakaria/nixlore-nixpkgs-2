From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ldaptor: 20.1.1 -> 21.2.0
Date: Mon, 01 Mar 2021 08:51:58 +0000
Message-ID: <114733.c787774700@nixpkgs.nixlore.dev>
In-Reply-To: <114733@nixpkgs.nixlore.dev>
References: <114733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114733#issuecomment-787774700
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114733` at 819af33b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.ldaptor <https://gist.github.com/ceccb14a0773f9bfb3195806afa8baff>
- python38Packages.ldaptor <https://gist.github.com/5cf2b40a86eacc33164d2c0af78a1604>
- python39Packages.ldaptor <https://gist.github.com/51d3a553c7777f409d64687f431693b2>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ldaptor/default.nix:34:3:
```
   |
34 |   meta = {
   |   ^
```
- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/ldaptor/default.nix:11:3:
```
   |
11 | , pythonAtLeast
   |   ^
```
