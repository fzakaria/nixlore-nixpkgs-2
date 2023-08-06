From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Sun, 06 Aug 2023 11:57:13 +0000
Message-ID: <247357.rc1285207857@nixpkgs.nixlore.dev>
In-Reply-To: <247357.rc1285197639@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev> <247357.rc1285197639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#discussion_r1285207857
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -36,52 +37,66 @@ let
> [...]
>        repo = "emacs";
> -      rev = "28.2";
> -      hash = "sha256-4oSLcUDR0MOEt53QOiZSVU8kPJ67GwugmBxdX3F15Ag=";
> +      inherit rev hash;
>      };
>  
> -    meta = mainlineMeta;
> +    meta = mainlineMeta version;

To parameterize changelog.
