From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 30 Oct 2022 22:19:59 +0000
Message-ID: <198314.rc1008935774@nixpkgs.nixlore.dev>
In-Reply-To: <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1008935774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -689,6 +693,71 @@ in
> [...]
> +
> +            levels = mkOption {
> +              type = types.str;
> +              default = "1:2";
> +              example = "1:2:2";
> +              description = lib.mdDoc ''
> +                The levels parameter defines hierarchy levels of a cache: from 1 to 3,
> +                each level accepts values 1 or 2.

This doesn't explain what the difference between 2 and 3 numbers. Can we simply link the upstream doc?
