From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-theme-tools: init at 4.2.0
Date: Thu, 18 Nov 2021 15:27:42 +0000
Message-ID: <146361.rc752354760@nixpkgs.nixlore.dev>
In-Reply-To: <146361.patch.f77e5fd2d386@nixpkgs.nixlore.dev>
References: <146361@nixpkgs.nixlore.dev> <146361.patch.f77e5fd2d386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146361#discussion_r752354760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ibus-theme-tools/default.nix b/pkgs/tools/misc/ibus-theme-tools/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, python3Packages, fetchFromGitHub, gettext }:
> +
> +python3Packages.buildPythonPackage rec {

Should likely be `buildPythonApplication`.
