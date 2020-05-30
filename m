From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: init at 0.0.14
Date: Sat, 30 May 2020 19:11:06 +0000
Message-ID: <89142.rc432879636@nixpkgs.nixlore.dev>
In-Reply-To: <89142.rc432879274@nixpkgs.nixlore.dev>
References: <89142@nixpkgs.nixlore.dev> <89142.rc432879274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89142#discussion_r432879636
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, fetchFromGitHub
> +, python38Packages
> +}:
> +
> +with python38Packages;
> +

I added this because the app requires Py >= 3.8. What's a better way?
