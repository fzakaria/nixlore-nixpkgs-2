From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fairymax: enable clang/darwin build
Date: Sat, 20 Feb 2021 05:18:57 +0000
Message-ID: <113728.rc579598409@nixpkgs.nixlore.dev>
In-Reply-To: <113728.patch.87f151424f9c@nixpkgs.nixlore.dev>
References: <113728@nixpkgs.nixlore.dev> <113728.patch.87f151424f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113728#discussion_r579598409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fairymax/default.nix b/pkgs/games/fairymax/default.nix
> @@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = lib.licenses.free ;
>      maintainers = [lib.maintainers.raskin];
> -    platforms = lib.platforms.linux;

Can we set this to platforms.all?
