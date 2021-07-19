From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/klipper: Tweaks
Date: Mon, 19 Jul 2021 21:26:36 +0000
Message-ID: <130616.rc672643147@nixpkgs.nixlore.dev>
In-Reply-To: <130616.rc672512701@nixpkgs.nixlore.dev>
References: <130616@nixpkgs.nixlore.dev> <130616.rc672512701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130616#discussion_r672643147
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -17,6 +17,26 @@ in
> [...]
> +        default = null;
> +        description = ''
> +          Group account under which Klipper runs.
> +
> +          If null is specified (default), a temporary user will be created by systemd.
> +        '';
> +      };
> +

If it's `null` then it will use `DynamicUser` same as the current behavior.
