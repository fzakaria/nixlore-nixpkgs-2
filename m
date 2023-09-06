From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-qt5-theme: init at unstable-2022-05-21
Date: Wed, 06 Sep 2023 14:45:16 +0000
Message-ID: <253233.rc1317402315@nixpkgs.nixlore.dev>
In-Reply-To: <253233.patch.3c3cb142f122@nixpkgs.nixlore.dev>
References: <253233@nixpkgs.nixlore.dev> <253233.patch.3c3cb142f122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253233#discussion_r1317402315
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/dracula-qt5-theme/default.nix b/pkgs/data/themes/dracula-qt5-theme/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +let
> +  themeName = "Dracula";

Should unused?
