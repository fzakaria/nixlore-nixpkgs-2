From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-flask-sqlalchemy: init at 0.2.0
Date: Sun, 07 Mar 2021 20:54:54 +0000
Message-ID: <115358.c792351283@nixpkgs.nixlore.dev>
In-Reply-To: <115358@nixpkgs.nixlore.dev>
References: <115358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115358#issuecomment-792351283
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115358` at c5c50401 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- python38Packages.pylint-flask-sqlalchemy <https://gist.github.com/057a7497ce638e0088bd3a78683a84ad>

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Flask-SQLAlchemy-2.4.4

Near pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix:28:3:
```
   |
28 |   checkInputs = [ pytest flask_sqlalchemy ];
   |   ^
```
Near pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix:24:3:
```
   |
24 |   propagatedBuildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 115358` at c5c50401 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- python38Packages.pylint-flask-sqlalchemy <https://gist.github.com/f275e48fa0673a5e0a21e631f53a6f32>

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Flask-SQLAlchemy-2.4.4

Near pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix:28:3:
```
   |
28 |   checkInputs = [ pytest flask_sqlalchemy ];
   |   ^
```
Near pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix:24:3:
```
   |
24 |   propagatedBuildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-flask-sqlalchemy/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
