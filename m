From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Tue, 01 Sep 2020 19:55:32 +0000
Message-ID: <96042.rc481394850@nixpkgs.nixlore.dev>
In-Reply-To: <96042.rc481354519@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev> <96042.rc481354519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#discussion_r481394850
X-GitHub-Login: rnhmjoj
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

Thanks for the suggestions. The rewording looks good to me: I've implemented it.
