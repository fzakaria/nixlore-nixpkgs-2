From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: init at 0.0.14
Date: Sat, 30 May 2020 20:07:41 +0000
Message-ID: <89142.rc432883151@nixpkgs.nixlore.dev>
In-Reply-To: <89142.patch.c56b2821a1b6@nixpkgs.nixlore.dev>
References: <89142@nixpkgs.nixlore.dev> <89142.patch.c56b2821a1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89142#discussion_r432883151
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchFromGitHub
> +, buildPythonApplication
> +, requests
> +}:
> +
> +# Requires python >= 3.8

you can drop this comment once you add `disabled = ...` below
