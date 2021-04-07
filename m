From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{panel,bokeh}: update packages
Date: Wed, 07 Apr 2021 21:38:35 +0000
Message-ID: <118737.rc609086592@nixpkgs.nixlore.dev>
In-Reply-To: <118737.patch.5e2eccd2981f@nixpkgs.nixlore.dev>
References: <118737@nixpkgs.nixlore.dev> <118737.patch.5e2eccd2981f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118737#discussion_r609086592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
> @@ -8,19 +8,39 @@
> [...]
> -  # Version 10 attempts to download models from the web during build-time
> -  # https://github.com/holoviz/panel/issues/1819
> +  version = "0.11.1";
>  
> +  # Don't forget to also update the node packages
> +  # 1. retrieve the package.json file
> +  # 2. nix shell nixpkgs#nodePackages.node2nix
> +  # 3. node2nix

Maybe an update script for this should be written.
