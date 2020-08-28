From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] kbounce: init 20.04.3
Date: Fri, 28 Aug 2020 07:17:09 +0000
Message-ID: <93840.rc478877022@nixpkgs.nixlore.dev>
In-Reply-To: <93840.rc478799478@nixpkgs.nixlore.dev>
References: <93840@nixpkgs.nixlore.dev> <93840.rc478799478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93840#discussion_r478877022
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kigo.nix b/pkgs/applications/kde/kigo.nix
> @@ -0,0 +1,22 @@
> +{ mkDerivation, lib, extra-cmake-modules, kdoctools, ki18n, kio, libkdegames, knewstuff }:
> +
> +mkDerivation {
> +  name = "kigo";
> +  meta = with lib; {
> +    homepage = "https://kde.org/applications/en/games/org/kde.kigo";
> +    description = "Kigo est une implémentation libre du jeu de Go";

wrong copy paste I guess, I should start a new PR from staging ?
