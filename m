From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: init at 0.95a-RC15
Date: Sun, 03 Oct 2021 16:51:52 +0000
Message-ID: <140064.rc720855695@nixpkgs.nixlore.dev>
In-Reply-To: <140064.rc720745548@nixpkgs.nixlore.dev>
References: <140064@nixpkgs.nixlore.dev> <140064.rc720745548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140064#discussion_r720855695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, openjdk8
> +, stdenv
> +, xorg
> +}:
> +
> +let
> +  openjdk = openjdk8;
> +in

> I thought it was fine. Like in 

well, kinda, it would be better if it would be done in all-packages.

> Do you mean an override in pkgs/top-level/all-packages.nix?

yes
