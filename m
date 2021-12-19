From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencbm: init at 0.4.99.103
Date: Sun, 19 Dec 2021 17:54:51 +0000
Message-ID: <151349.rc771981459@nixpkgs.nixlore.dev>
In-Reply-To: <151349.patch.d7781bebeec3@nixpkgs.nixlore.dev>
References: <151349@nixpkgs.nixlore.dev> <151349.patch.d7781bebeec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151349#discussion_r771981459
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opencbm/default.nix b/pkgs/tools/misc/opencbm/default.nix
> @@ -0,0 +1,27 @@
> +{stdenv, lib, fetchFromGitHub, pkg-config, libusb1, cc65, ncurses}:

Leave one per line:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cc65
, ncurses
, libusb
, pkg-config
}:
```
