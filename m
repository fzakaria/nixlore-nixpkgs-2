From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberation-circuit: init at 1.3
Date: Fri, 13 Aug 2021 09:24:55 +0000
Message-ID: <133619.rc688374459@nixpkgs.nixlore.dev>
In-Reply-To: <133619.rc688364352@nixpkgs.nixlore.dev>
References: <133619@nixpkgs.nixlore.dev> <133619.rc688364352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133619#discussion_r688374459
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/liberation-circuit/default.nix b/pkgs/games/liberation-circuit/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Linux packaging assets
> +    (fetchurl {
> +      url = "https://patch-diff.githubusercontent.com/raw/linleyh/liberation-circuit/pull/44.patch";
> +      sha256 = "0rvbfvnp3m2yj0mi3g2v2nyrdjj9xr0bzwd8bz20bg2shd4vnj85";
> +    })

Thanks for the tip! I've applied this
