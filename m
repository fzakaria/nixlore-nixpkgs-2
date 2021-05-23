From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jep: init at 3.9.1
Date: Sun, 23 May 2021 18:44:12 +0000
Message-ID: <124184.c846607108@nixpkgs.nixlore.dev>
In-Reply-To: <124184@nixpkgs.nixlore.dev>
References: <124184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124184#issuecomment-846607108
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124184` at 81523029 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jep
- python39Packages.jep

--------

Result of `nixpkgs-review pr 124184` at 81523029 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jep
- python39Packages.jep

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jep/default.nix:11:3:
```
   |
11 |   buildInputs = [ jre ];
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/jep/default.nix:11:3:
```
   |
11 |   buildInputs = [ jre ];
   |   ^
```
