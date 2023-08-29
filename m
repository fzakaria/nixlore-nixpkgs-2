From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 29 Aug 2023 19:22:51 +0000
Message-ID: <251687.rc1309262471@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581274@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1309262471
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +            type = types.bool;
> +            default = true;
> +            description = mdDoc "Whether to log to stdout (will go to systemd service). Level can be changed with logLevel.";
> +          };
> +          blockDailyCheck = mkOption {
> +            type = types.bool;
> +            default = true;
> +            description = mdDoc "Disable telemetry. This has priority over the 'Server telemetry' setting in admin panel.";

I'm not sure I understand your comment. From what I read in the code, this enables telemetry by default, as disabling is set to `false`... Right?
