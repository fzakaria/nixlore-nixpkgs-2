From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Mon, 15 Mar 2021 20:51:21 +0000
Message-ID: <116460.rc594674814@nixpkgs.nixlore.dev>
In-Reply-To: <116460.patch.5069b4da474d@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev> <116460.patch.5069b4da474d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#discussion_r594674814
X-GitHub-Login: fogti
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

GLC is provided by `quesoglc`, at least in Gentoo it is used by the package: https://github.com/gentoo/gentoo/blob/master/games-action/chromium-bsu/chromium-bsu-0.9.15.1-r1.ebuild#L19
