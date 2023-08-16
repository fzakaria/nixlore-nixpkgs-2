From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cursor: init at 2.0.0
Date: Wed, 16 Aug 2023 04:32:19 +0000
Message-ID: <249423.rc1295367655@nixpkgs.nixlore.dev>
In-Reply-To: <249423.rc1295365620@nixpkgs.nixlore.dev>
References: <249423@nixpkgs.nixlore.dev> <249423.rc1295365620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249423#discussion_r1295367655
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/google-cursor/default.nix b/pkgs/data/icons/google-cursor/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    }
> +    {
> +      name = "White";
> +      hash = "sha256-eT/Zy6O6TBD6G8q/dg+9rNYDHutLLxEY1lvLDP90b+g=";
> +    }
> +  ];
> +in
> +stdenvNoCC.mkDerivation rec {

Oh sure, I'll do that tomorrow, thanks!
