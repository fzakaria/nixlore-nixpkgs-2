From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: added generation of javascript files, added module
Date: Sat, 07 Aug 2021 17:12:40 +0000
Message-ID: <132974.rc684656431@nixpkgs.nixlore.dev>
In-Reply-To: <132974.rc684649174@nixpkgs.nixlore.dev>
References: <132974@nixpkgs.nixlore.dev> <132974.rc684649174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974#discussion_r684656431
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "isso";
> +        description = "isso service group.";
> +      };
> +
> +      config = mkOption {

Can you link that RFC? Actually I wanted to prevent migrating [all configuration params](https://posativ.org/isso/docs/configuration/server/) to NixOS.
