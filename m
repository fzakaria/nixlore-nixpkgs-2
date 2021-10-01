From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 01 Oct 2021 03:06:29 +0000
Message-ID: <139174.rc719906155@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc715952560@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc715952560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r719906155
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +      rate_limit.post_per_second = mkDefault 600;
> +      rate_limit.register = mkDefault 3;
> +      rate_limit.register_per_second = mkDefault 3600;
> +      rate_limit.image = mkDefault 6;
> +      rate_limit.image_per_second = mkDefault 3600;
> +    };
> +
> +    # TODO: Check if this can't be put under /var/lib

I think this has been addressed, feel free to comment if it could use improvements.
