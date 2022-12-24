From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 24 Dec 2022 22:16:21 +0000
Message-ID: <207194.rc1056877753@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1056808191@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1056808191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1056877753
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,366 @@
> [...]
> +        user = mkOption {
> +          type = types.str;
> +          default = "pixelfed";
> +          description = lib.mdDoc "Database user.";
> +        };
> +
> +        password = mkOption {
> +          type = types.nullOr types.str;

Not relevant anymore, MySQL socket auth is used.
