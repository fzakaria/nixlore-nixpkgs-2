From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrap: init at 0.3.1
Date: Wed, 12 May 2021 21:07:35 +0000
Message-ID: <121563.rc631402925@nixpkgs.nixlore.dev>
In-Reply-To: <121563.patch.3c93d355b477@nixpkgs.nixlore.dev>
References: <121563@nixpkgs.nixlore.dev> <121563.patch.3c93d355b477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121563#discussion_r631402925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/wrap/default.nix b/pkgs/tools/text/wrap/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  vendorSha256 = "03q5a5lm8zj1523gxkbc0y6a3mjj1z2h7nrr2qcz8nlghvp4cfaz";
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "courier-prime-variants.patch";
> +      url = "https://github.com/Wraparound/wrap/compare/v0.3.1...b72c280b6eddba9ec7b3507c1f143eb28a85c9c1.patch";
> +      sha256 = "0cw6vsc37j748kzsyr2w8cx1pmm19z1pij95pk25204yqljbbz84";
> +    })

Actually I think we only need https://github.com/Wraparound/wrap/commit/b72c280b6eddba9ec7b3507c1f143eb28a85c9c1.
