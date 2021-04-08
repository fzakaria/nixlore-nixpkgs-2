From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse-cli: init at 0.3.7
Date: Thu, 08 Apr 2021 23:09:03 +0000
Message-ID: <118862.c816291426@nixpkgs.nixlore.dev>
In-Reply-To: <118862@nixpkgs.nixlore.dev>
References: <118862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118862#issuecomment-816291426
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118862` at 071b25a1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- clickhouse-cli (python38Packages.clickhouse-cli)
- python39Packages.clickhouse-cli

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/clickhouse-cli/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/clickhouse-cli/default.nix:30:0:
```
   |
30 |     description = "A third-party client for the Clickhouse DBMS server.";
   | ^
```
--------

Result of `nixpkgs-review pr 118862` at 071b25a1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- clickhouse-cli (python38Packages.clickhouse-cli)
- python39Packages.clickhouse-cli

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/clickhouse-cli/default.nix:30:0:
```
   |
30 |     description = "A third-party client for the Clickhouse DBMS server.";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/clickhouse-cli/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
