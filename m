From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: init at 0.95a-RC15
Date: Tue, 05 Oct 2021 14:04:05 +0000
Message-ID: <140064.rc722275743@nixpkgs.nixlore.dev>
In-Reply-To: <140064.rc720745548@nixpkgs.nixlore.dev>
References: <140064@nixpkgs.nixlore.dev> <140064.rc720745548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140064#discussion_r722275743
X-GitHub-Login: bbigras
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

Like this?

https://github.com/NixOS/nixpkgs/pull/140064/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R9291-R9293
