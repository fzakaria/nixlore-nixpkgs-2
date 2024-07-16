From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Meillisearch: module cleanup
Date: Tue, 16 Jul 2024 23:53:31 +0000
Message-ID: <137078.rc1680185727@nixpkgs.nixlore.dev>
In-Reply-To: <137078.patch.1edab19b5232@nixpkgs.nixlore.dev>
References: <137078@nixpkgs.nixlore.dev> <137078.patch.1edab19b5232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137078#discussion_r1680185727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -0,0 +1,129 @@
> [...]
> +        Sets the maximum size of accepted JSON payloads.
> +        Value must be given in bytes or explicitly stating a base unit.
> +        For example, the default value can be written as 107374182400, '107.7Gb', or '107374 Mb'.
> +        Default is ~ 100 MB
> +      '';
> +      default = "104857600";
> +      type = types.str;
> +    };

This option is not hooked up to anything.
