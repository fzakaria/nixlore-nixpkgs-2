From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Add overrideable package switch
Date: Sun, 10 Jan 2021 23:10:10 +0000
Message-ID: <108966.rc554637476@nixpkgs.nixlore.dev>
In-Reply-To: <108966.rc554631821@nixpkgs.nixlore.dev>
References: <108966@nixpkgs.nixlore.dev> <108966.rc554631821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108966#discussion_r554637476
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -109,6 +109,12 @@ in
>          description = "Host to bind to. Defaults binding on all addresses.";
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.murmur;

Thanks! Fixed.
