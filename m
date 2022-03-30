From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Wed, 30 Mar 2022 15:33:24 +0000
Message-ID: <166081.rc838687788@nixpkgs.nixlore.dev>
In-Reply-To: <166081.rc838029319@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.rc838029319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r838687788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    sha256 = "05xz7y7qax9nkkq1b7h7llqmjqrsysw88ni5adihpc2dgr8b9wnr";
> +  };
> +in
> +
> +stdenv.mkDerivation {
> +  pname = "xash3d";
> +  version = "0.19.2";
> +  inherit xash3d hlsdk valve;

Please use the nix variables instead of relying on bash.
