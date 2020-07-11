From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] granatier: init at 19.12.3
Date: Sat, 11 Jul 2020 14:37:51 +0000
Message-ID: <92883.rc453201193@nixpkgs.nixlore.dev>
In-Reply-To: <92883.rc453200130@nixpkgs.nixlore.dev>
References: <92883@nixpkgs.nixlore.dev> <92883.rc453200130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92883#discussion_r453201193
X-GitHub-Login: freezeboy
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

true, there is no version attribute in the derivation, but the name of the generated package still has one, I didn't look how they did it,

don't know how to properly fix this
