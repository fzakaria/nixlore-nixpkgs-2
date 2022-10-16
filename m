From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duckdns: init
Date: Sun, 16 Oct 2022 23:33:56 +0000
Message-ID: <196297.rc996525186@nixpkgs.nixlore.dev>
In-Reply-To: <196297.patch.a4849b2b2d0b@nixpkgs.nixlore.dev>
References: <196297@nixpkgs.nixlore.dev> <196297.patch.a4849b2b2d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196297#discussion_r996525186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,74 @@
> [...]
> +        description = lib.mdDoc ''
> +          The DuckDNS subdomain to update.
> +        '';
> +      };
> +
> +      token = mkOption {
> +        type = types.str;
> +        example = "a7c4d0ad-114e-40ef-ba1d-d217904a50f2";

The secret should not be put plain into the nix store.
