From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Tue, 01 Sep 2020 20:48:02 +0000
Message-ID: <96042.rc481421770@nixpkgs.nixlore.dev>
In-Reply-To: <96042.rc481354519@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev> <96042.rc481354519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#discussion_r481421770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -326,110 +326,15 @@ rec {
> [...]
> -      };
> +    # drop this in the future:
> +    loaOf =
> +      let msg =
> +        ''
> +          `types.loaOf` is deprecated and mixing list with attribute values
> +          is no longer possible; use only `types.attrsOf` instead.
> +          See https://git.io/JUvd1 for the motivation.

Could we not use URL shorteners? They obscure the target location and in this case the URL is not even that long.
