From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 01:09:17 +0000
Message-ID: <229551.rc1183169417@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1183130032@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1183130032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1183169417
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,77 @@
> +{ lib
> +, mkYarnPackage
> +, fetchFromGitHub
> +, gitUpdater
> +, makeWrapper
> +, makeDesktopItem
> +, electron

I don't think there's any need to unless the application is broken in current Electron.
