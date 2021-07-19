From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.1.1rc1 -> 2.1.2
Date: Mon, 19 Jul 2021 20:17:14 +0000
Message-ID: <130658.c882831327@nixpkgs.nixlore.dev>
In-Reply-To: <130658@nixpkgs.nixlore.dev>
References: <130658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130658#issuecomment-882831327
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130658` at 748eaa71 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apache-airflow
- python38Packages.apache-airflow
- python39Packages.apache-airflow

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'importlib_metadata~=1.7' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/apache-airflow/default.nix:225:0:
```
    |
225 |     description = "Programmatically author, schedule and monitor data pipelines";
    | ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/development/python-modules/apache-airflow/default.nix:6:3:
```
  |
6 | , writeText
  |   ^
```
--------

Result of `nixpkgs-review pr 130658` at 748eaa71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apache-airflow
- python38Packages.apache-airflow
- python39Packages.apache-airflow

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'importlib_metadata~=1.7' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/apache-airflow/default.nix:225:0:
```
    |
225 |     description = "Programmatically author, schedule and monitor data pipelines";
    | ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/development/python-modules/apache-airflow/default.nix:6:3:
```
  |
6 | , writeText
  |   ^
```
