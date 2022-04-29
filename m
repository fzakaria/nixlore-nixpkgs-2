From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: allow webDomain option
Date: Fri, 29 Apr 2022 16:01:59 +0000
Message-ID: <160916.rc861943034@nixpkgs.nixlore.dev>
In-Reply-To: <160916.rc840427257@nixpkgs.nixlore.dev>
References: <160916@nixpkgs.nixlore.dev> <160916.rc840427257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160916#discussion_r861943034
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -215,6 +216,25 @@ in {
>          type = lib.types.str;
>        };
>  
> +      webDomain = lib.mkOption {
> +        description = ''
> +          You can use this option if you want the Mastodon username domain part to

I think you are right, I will close this
