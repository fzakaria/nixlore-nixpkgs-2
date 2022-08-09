From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Tue, 09 Aug 2022 09:05:55 +0000
Message-ID: <181478.rc941091892@nixpkgs.nixlore.dev>
In-Reply-To: <181478.rc941033883@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev> <181478.rc941033883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#discussion_r941091892
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -180,6 +180,35 @@ with lib;
> [...]
> +    };
> +
> +    recommendedTlsSettings = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = "
> +        Enable recommended TLS settings.
> +      ";

Updated, fixed the original as well
