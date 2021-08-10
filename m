From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_wsgi: 4.7.1 -> 4.9.0
Date: Tue, 10 Aug 2021 18:58:52 +0000
Message-ID: <133403.c896237406@nixpkgs.nixlore.dev>
In-Reply-To: <133403@nixpkgs.nixlore.dev>
References: <133403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133403#issuecomment-896237406
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133403` at e87237b4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mod_wsgi (apacheHttpdPackages.mod_wsgi)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/apache-modules/mod_wsgi/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/http/apache-modules/mod_wsgi/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 133403` at e87237b4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mod_wsgi (apacheHttpdPackages.mod_wsgi)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
