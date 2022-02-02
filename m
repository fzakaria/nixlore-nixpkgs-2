From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:31:52 +0000
Message-ID: <141883.rc797609145@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797609145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma/default.nix b/pkgs/tools/misc/qarma/default.nix
> @@ -0,0 +1,39 @@
> +{ mkDerivation
> +, lib
> +, fetchFromGitHub
> +, wrapQtAppsHook
> +, qtbase
> +, qmake
> +, qtx11extras ? null # qt5
> +, qt5compat ? null # qt6

We do not want to use ``? null`` in inputs.
