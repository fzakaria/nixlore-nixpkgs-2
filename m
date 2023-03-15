From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: change `acmeCA` default to `null`, omit empty `bind` directive
Date: Wed, 15 Mar 2023 09:34:00 +0000
Message-ID: <219791.rc1136770656@nixpkgs.nixlore.dev>
In-Reply-To: <219791.patch.93b9fc8ac0ec@nixpkgs.nixlore.dev>
References: <219791@nixpkgs.nixlore.dev> <219791.patch.93b9fc8ac0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219791#discussion_r1136770656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -245,15 +245,22 @@ in
>      };
>  
>      acmeCA = mkOption {
> -      default = "https://acme-v02.api.letsencrypt.org/directory";
> +      default = null;
>        example = "https://acme-staging-v02.api.letsencrypt.org/directory";

We should adapt the example
