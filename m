From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 20:11:31 +0000
Message-ID: <257733.rc1456422653@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1454275581@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1454275581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1456422653
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,235 @@
> [...]
> +        '';
> +      };
> +
> +      enableSystemTray = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = mdDoc ''
> +          A System Tray icon will be tried to be created.

Done
