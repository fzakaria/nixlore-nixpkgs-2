From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Thu, 23 Feb 2023 07:07:55 +0000
Message-ID: <217536.rc1115301261@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1113498080@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1113498080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1115301261
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +271,15 @@ in
>        '';
>      };
>  
> +    enableReload = mkOption {
> +      default = false;

> Should we enable it by default, the mention of the grace_period setting should be in the release notes (maybe in the backwards incompatibilities section?).

I agree.

I am slightly prefer to enable it by default in this pr, but it's also fine to do that in another pr if needed.

This is not a blocker to get my approval.
