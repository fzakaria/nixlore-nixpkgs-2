From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 31 Aug 2023 17:02:42 +0000
Message-ID: <251687.rc1311935954@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581274@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1311935954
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

No, I reviewed the latest version, where `default = false`.

> Upstream enables it by default and doesn't even show the setting in the example config so it's a bit rude to turn on by default, as much as I'd love to.

This to me is hard to understand given that you are turn the telemetry on, by not disabling it.
