From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option changeMaxTootChars
Date: Fri, 12 Mar 2021 23:46:49 +0000
Message-ID: <116104.rc593510576@nixpkgs.nixlore.dev>
In-Reply-To: <116104.patch.9d89bdb3b80f@nixpkgs.nixlore.dev>
References: <116104@nixpkgs.nixlore.dev> <116104.patch.9d89bdb3b80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116104#discussion_r593510576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -216,6 +217,12 @@ in {
>          default = true;
>        };
>  
> +      changeMaxTootChars = lib.mkOption {
> +        description = "Change maximum allowed character count. Default 500 character count.";
> +        type = lib.types.nullOr lib.types.int;
> +        default = null;

This is a bit confusing why the default is null but the text tells you 500.
