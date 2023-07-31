From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 31 Jul 2023 18:11:36 +0000
Message-ID: <221318.rc1279703747@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1279703747
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -151,10 +169,53 @@ in {
> [...]
> +            "url-preview"  # Support for oEmbed URL previews
> +            "user-search"  # Support internationalized domain names in user-search
> +          ]
> +        '';
>          description = lib.mdDoc ''
> -          Overridable attribute of the matrix synapse server package to use.
> +          Explicitly install extras provided by matrix-synapse. Most
> +          will reconfigure some additional configuration.

Typo?
```suggestion
          will require some additional configuration.
```
