From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_wsgi: 4.7.1 -> 4.8.0
Date: Mon, 24 May 2021 03:32:56 +0000
Message-ID: <124218.c846707736@nixpkgs.nixlore.dev>
In-Reply-To: <124218@nixpkgs.nixlore.dev>
References: <124218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124218#issuecomment-846707736
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124218` at 2c647551 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mod_wsgi (apacheHttpdPackages.mod_wsgi)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/http/apache-modules/mod_wsgi/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/apache-modules/mod_wsgi/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 124218` at 2c647551 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mod_wsgi (apacheHttpdPackages.mod_wsgi)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
