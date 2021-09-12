From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-ldap3: 0.1.4 -> 0.1.5
Date: Sun, 12 Sep 2021 07:02:45 +0000
Message-ID: <137481.c917571921@nixpkgs.nixlore.dev>
In-Reply-To: <137481@nixpkgs.nixlore.dev>
References: <137481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137481#issuecomment-917571921
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137481` at 03d20cbc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- matrix-synapse-plugins.matrix-synapse-ldap3

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/matrix-synapse/plugins/ldap3.nix:16:3:
```
   |
16 |   checkInputs = [ ldaptor mock ];
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/matrix-synapse/plugins/ldap3.nix:5:0:
```
  |
5 |   version = "0.1.5";
  | ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/matrix-synapse/plugins/ldap3.nix:16:3:
```
   |
16 |   checkInputs = [ ldaptor mock ];
   |   ^
```
--------

Result of `nixpkgs-review pr 137481` at 03d20cbc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- matrix-synapse-plugins.matrix-synapse-ldap3

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/matrix-synapse/plugins/ldap3.nix:5:0:
```
  |
5 |   version = "0.1.5";
  | ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/matrix-synapse/plugins/ldap3.nix:16:3:
```
   |
16 |   checkInputs = [ ldaptor mock ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/matrix-synapse/plugins/ldap3.nix:16:3:
```
   |
16 |   checkInputs = [ ldaptor mock ];
   |   ^
```
