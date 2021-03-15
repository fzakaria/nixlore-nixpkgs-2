From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Mon, 15 Mar 2021 21:40:36 +0000
Message-ID: <116460.rc594702534@nixpkgs.nixlore.dev>
In-Reply-To: <116460.rc594674814@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev> <116460.rc594674814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#discussion_r594702534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chromium-bsu/default.nix b/pkgs/games/chromium-bsu/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    libGLU
> +    openal
> +  ];
> +
> +  # Autodetection is somewhat buggy
> +  configureFlags = [
> +    "--disable-glpng"
> +    "--disable-glc"

Done!
