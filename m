From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cura: 4.10.0 -> 4.12.1, cura_stable: fix
Date: Mon, 13 Dec 2021 20:30:58 +0000
Message-ID: <150544.c992868407@nixpkgs.nixlore.dev>
In-Reply-To: <150544@nixpkgs.nixlore.dev>
References: <150544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150544#issuecomment-992868407
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also update all the other ultimaker packages:
```
$ rg ultimaker -il
pkgs/development/libraries/libnest2d/default.nix
pkgs/development/python-modules/libarcus/default.nix
pkgs/development/python-modules/libsavitar/default.nix
pkgs/development/python-modules/pynest2d/default.nix
pkgs/development/python-modules/uranium/default.nix
pkgs/applications/misc/curaengine/default.nix
pkgs/applications/misc/curaengine/stable.nix
pkgs/applications/misc/cura/default.nix
```
(except for the "stable" version of curaengine of course)
