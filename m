From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] granatier: init at 19.12.3
Date: Sat, 11 Jul 2020 14:25:06 +0000
Message-ID: <92883.rc453200130@nixpkgs.nixlore.dev>
In-Reply-To: <92883.patch.bf6559d0084f@nixpkgs.nixlore.dev>
References: <92883@nixpkgs.nixlore.dev> <92883.patch.bf6559d0084f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92883#discussion_r453200130
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/granatier.nix b/pkgs/applications/kde/granatier.nix
> @@ -0,0 +1,17 @@
> +{ mkDerivation, lib
> +, libkdegames, extra-cmake-modules
> +, kdeclarative, knewstuff
> +}:
> +
> +mkDerivation {
> +  name = "granatier";

This seems to match the pattern set by other KDE applications, but I would have expected to see `version` defined somewhere. But I'm not that familiar with the KDE infrastructure.
