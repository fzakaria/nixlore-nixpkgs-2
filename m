From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Wed, 16 Mar 2022 20:27:43 +0000
Message-ID: <164260.rc828417457@nixpkgs.nixlore.dev>
In-Reply-To: <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r828417457
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nix-ld/default.nix b/pkgs/os-specific/linux/nix-ld/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    in "${libDir}/${ldName}";
> +
> +    meta = with lib; {
> +      description = "Run unpatched dynamic binaries on NixOS";
> +      homepage = "https://github.com/Mic92/nix-ld";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ mic92 ];
> +      platforms = platforms.unix;

does it also work on darwin and BSD?
