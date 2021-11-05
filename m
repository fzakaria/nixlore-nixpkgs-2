From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 16:46:43 +0000
Message-ID: <141650.rc743822802@nixpkgs.nixlore.dev>
In-Reply-To: <141650.patch.354b24078289@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.patch.354b24078289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743822802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -1,20 +1,23 @@
> [...]
>    };
>  
> -  cargoSha256 = "sha256-NZpqCl37dZUvXmn4Q1Pvbz3LSxk1s0s5x1CBO0POA/4=";
> +  cargoSha256 = "sha256-hPGzTUe9WWUIZd7yuLNtD2wirB8EuhAeoXV7jWZzuQI=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
>  
> +  # port collision issues

On darwin or only on Linux?
