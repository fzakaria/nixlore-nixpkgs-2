From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: 0.24.0 -> 0.25.0
Date: Wed, 25 Aug 2021 21:31:46 +0000
Message-ID: <135542.rc696128206@nixpkgs.nixlore.dev>
In-Reply-To: <135542.patch.317f4af37e89@nixpkgs.nixlore.dev>
References: <135542@nixpkgs.nixlore.dev> <135542.patch.317f4af37e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135542#discussion_r696128206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-tui/default.nix b/pkgs/applications/audio/spotify-tui/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +    sha256 = "sha256-L5gg6tjQuYoAC89XfKE38KCFONwSAwfNoFEUPH4jNAI=";
>    };
>  
> -  cargoSha256 = "1l91xcgr3hcjaphns1hs0i8w1ynxqwx7rbgpl0i5xnyrkw0gn9lj";
> +  cargoSha256 = "sha256-iucI4/iMF+uXRlnMttobu4xo3IQXq7tGiSSN8eCrLM0=";
>  
>    nativeBuildInputs = [ installShellFiles ] ++ lib.optionals stdenv.isLinux [ pkg-config python3 ];
>    buildInputs = [ ]

This ``[ ]`` is unecessary.
