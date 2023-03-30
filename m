From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: change `acmeCA` default to `null`, omit empty `bind` directive
Date: Thu, 30 Mar 2023 21:42:31 +0000
Message-ID: <219791.rc1153815691@nixpkgs.nixlore.dev>
In-Reply-To: <219791.rc1136770656@nixpkgs.nixlore.dev>
References: <219791@nixpkgs.nixlore.dev> <219791.rc1136770656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219791#discussion_r1153815691
X-GitHub-Login: emilylange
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

@SuperSandro2000 can you please share what you had in mind?
