From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Sun, 25 Apr 2021 20:59:17 +0000
Message-ID: <113185.rc619877184@nixpkgs.nixlore.dev>
In-Reply-To: <113185.rc615806773@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.rc615806773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r619877184
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  let
> +    cfg = config.services.libreddit;
> +
> +    args = concatStringsSep " " ([
> +      "--port ${toString cfg.port}"
> +      "--address ${cfg.address}"
> +    ] ++ optional cfg.redirect "--redirect-https");

This feature was removed.
