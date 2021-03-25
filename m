From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Thu, 25 Mar 2021 20:53:20 +0000
Message-ID: <117614.c807467107@nixpkgs.nixlore.dev>
In-Reply-To: <117614@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#issuecomment-807467107
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117614` at 132aea4e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- radicale1 <https://gist.github.com/f6631bc8952b53aa2c9fbfd8e9b6e4fe>

  6 packages skipped due to time constraints:

- autofs5
- python38Packages.graphite-web
- python38Packages.suseapi
- python39Packages.graphite-web
- python39Packages.suseapi
- sssd

  6 packages built successfully:

- python38Packages.django-auth-ldap
- python38Packages.ldap
- python38Packages.ldappool
- python39Packages.django-auth-ldap
- python39Packages.ldap
- python39Packages.ldappool

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ldap/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117614` at 88916c3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- autofs5
- powerdns-admin
- python38Packages.django-auth-ldap
- python38Packages.graphite-web
- python38Packages.ldap
- python38Packages.ldappool
- python38Packages.suseapi
- python39Packages.django-auth-ldap
- python39Packages.graphite-web
- python39Packages.ldap
- python39Packages.ldappool
- python39Packages.suseapi
- radicale1
- sssd

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ldap/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
