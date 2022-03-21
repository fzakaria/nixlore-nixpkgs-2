From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Mon, 21 Mar 2022 10:08:23 +0000
Message-ID: <164260.rc830932952@nixpkgs.nixlore.dev>
In-Reply-To: <164260.rc828417457@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.rc828417457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r830932952
X-GitHub-Login: Mic92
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

The concept might work but surely not the implementation.
