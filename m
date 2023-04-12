From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only include Darwin target dependencies when targeting Darwin
Date: Wed, 12 Apr 2023 13:21:31 +0000
Message-ID: <225788.c1505268921@nixpkgs.nixlore.dev>
In-Reply-To: <225788@nixpkgs.nixlore.dev>
References: <225788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225788#issuecomment-1505268921
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same change needs to be applied to 1.18 and 1.19 as well.

Done and tested

```
$ nix run .#go_1_18
$ nix run .#go_1_19
$ nix run .#go_1_20
$ nix run .#pkgsCross.raspberryPi.buildPackages.go_1_18
$ nix run .#pkgsCross.raspberryPi.buildPackages.go_1_19
$ nix run .#pkgsCross.raspberryPi.buildPackages.go_1_20
```
