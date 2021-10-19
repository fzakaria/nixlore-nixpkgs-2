From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 07:58:45 +0000
Message-ID: <141883.rc731593930@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.4bdf5c54820e@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.4bdf5c54820e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731593930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -0,0 +1,70 @@
> +{ buildPythonPackage, python, fetchurl, lib, stdenv,
> +  cmake, ninja, qt6, shiboken6 }:
> +
> +let
> +  pnameCamel = "PySide6";

I don't think we need this variable at all. We can just use the string where it was used.
