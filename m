From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sat, 12 Aug 2023 13:38:35 +0000
Message-ID: <246923.rc1292305895@nixpkgs.nixlore.dev>
In-Reply-To: <246923.rc1285781743@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.rc1285781743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1292305895
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +38,166 @@ in {
> [...]
> +              '';
> +            };
> +            style = lib.mkOption {
> +              type = with lib.types; nullOr str;
> +              default = null;
> +              description = lib.mdDoc ''
> +                Path to the file used for an external style-sheet. This must be a
> +                valid absolute or relative URI.

It's an URI, can be a link or file:///somepath
