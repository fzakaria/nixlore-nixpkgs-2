From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluetooth_battery: init at 1.2.0
Date: Fri, 06 Nov 2020 16:08:34 +0000
Message-ID: <103023.rc518850700@nixpkgs.nixlore.dev>
In-Reply-To: <103023.patch.52d6ab301306@nixpkgs.nixlore.dev>
References: <103023@nixpkgs.nixlore.dev> <103023.patch.52d6ab301306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103023#discussion_r518850700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bluetooth_battery/default.nix b/pkgs/applications/misc/bluetooth_battery/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, pybluez }:
> +
> +buildPythonPackage rec {

This does not look like a library to me, but rather a case for `buildPythonApplication`.
