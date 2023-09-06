From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 0.21.5 -> 0.21.6
Date: Wed, 06 Sep 2023 14:08:25 +0000
Message-ID: <253611.c1708446970@nixpkgs.nixlore.dev>
In-Reply-To: <253611@nixpkgs.nixlore.dev>
References: <253611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253611#issuecomment-1708446970
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, grep does not show too many occurences:

```sh
$ grep -Flr dulwich pkgs | sort | xargs grep -Fc dulwich
pkgs/applications/networking/errbot/default.nix:1
pkgs/applications/version-management/rabbitvcs/default.nix:1
pkgs/development/python-modules/breezy/default.nix:2
pkgs/development/python-modules/dulwich/default.nix:5
pkgs/development/python-modules/dvc-studio-client/default.nix:2
pkgs/development/python-modules/hg-git/default.nix:2
pkgs/development/python-modules/klaus/default.nix:2
pkgs/development/python-modules/openstackdocstheme/default.nix:2
pkgs/development/python-modules/scmrepo/default.nix:2
pkgs/development/python-modules/simplekv/default.nix:2
pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json:1
pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/poetry.lock:64
pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml:1
pkgs/development/tools/reno/default.nix:1
pkgs/servers/web-apps/netbox/generic.nix:1
pkgs/servers/xandikos/default.nix:1
pkgs/tools/package-management/poetry/unwrapped.nix:2
pkgs/top-level/python-packages.nix:1
```
