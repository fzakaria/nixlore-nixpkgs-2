From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 15 Aug 2022 08:36:46 +0000
Message-ID: <186697.rc945527724@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945434907@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945434907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945527724
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  buildInputs = [
> +      pandoc
> +      deno
> +      esbuild
> +  ];
> +
> +  installPhase = ''

Solved in https://github.com/NixOS/nixpkgs/pull/186697/commits/ec9625cf7b85666835c5b59a3d9dd0cdbd009bc7
