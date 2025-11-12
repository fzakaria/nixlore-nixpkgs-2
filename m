From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Wed, 12 Nov 2025 19:35:48 +0000
Message-ID: <209181.rc2519550202@nixpkgs.nixlore.dev>
In-Reply-To: <209181.rc2410273844@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.rc2410273844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2519550202
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
> @@ -0,0 +1,141 @@
> [...]
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = format.type;
> +
> +        options.Fishnet = {

Done with all in lowercase.
