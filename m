From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: 0.7.17 -> 0.9.11
Date: Wed, 16 Aug 2023 06:25:30 +0000
Message-ID: <249470.rc1295430741@nixpkgs.nixlore.dev>
In-Reply-To: <249470.patch.467c723b66ea@nixpkgs.nixlore.dev>
References: <249470@nixpkgs.nixlore.dev> <249470.patch.467c723b66ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249470#discussion_r1295430741
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-panel/default.nix b/pkgs/applications/misc/nwg-panel/default.nix
> @@ -56,6 +57,6 @@ python3Packages.buildPythonApplication rec {
>      description = "GTK3-based panel for Sway window manager";
>      license = licenses.mit;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ ludovicopiero ];

can we set `mainProgram` as well? (to `nwg-panel`)
