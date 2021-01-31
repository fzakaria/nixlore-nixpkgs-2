From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: init at 8.0
Date: Sun, 31 Jan 2021 13:57:12 +0000
Message-ID: <111416.rc567430310@nixpkgs.nixlore.dev>
In-Reply-To: <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
References: <111416@nixpkgs.nixlore.dev> <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111416#discussion_r567430310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, libusb1, xorg, libxml2,
> +  ncurses5, bluez, libmhash, gimxAuth ? "" }:

```suggestion
{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, libusb1, xorg, libxml2
, ncurses5, bluez, libmhash, gimxAuth ? "" }:
```
