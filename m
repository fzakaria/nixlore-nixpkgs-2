From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.privacyidea-ldap-proxy: 0.6.1 -> 0.6.2, switch to python3
Date: Mon, 18 Oct 2021 18:12:25 +0000
Message-ID: <142108.c946035308@nixpkgs.nixlore.dev>
In-Reply-To: <142108@nixpkgs.nixlore.dev>
References: <142108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142108#issuecomment-946035308
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142108` at 53195544 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.privacyidea-ldap-proxy
- python39Packages.privacyidea-ldap-proxy

  2 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/privacyidea-ldap-proxy/default.nix:1:28:
```
  |
1 | { lib, buildPythonPackage, isPy3k, fetchFromGitHub, twisted, ldaptor, configobj }:
  |                            ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/privacyidea-ldap-proxy/default.nix:21:5:
```
   |
21 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 142108` at 53195544 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.privacyidea-ldap-proxy
- python39Packages.privacyidea-ldap-proxy

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/privacyidea-ldap-proxy/default.nix:21:5:
```
   |
21 |     license = licenses.agpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/privacyidea-ldap-proxy/default.nix:1:28:
```
  |
1 | { lib, buildPythonPackage, isPy3k, fetchFromGitHub, twisted, ldaptor, configobj }:
  |                            ^
```
