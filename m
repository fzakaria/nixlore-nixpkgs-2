From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Mon, 26 Jun 2023 23:22:27 +0000
Message-ID: <222536.rc1242921393@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1242524468@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1242524468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1242921393
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1279 @@
> [...]
> +                  This is enabled by default, since the vase majority of devices
> +                  are expected to support this.
> +                '';
> +              };
> +
> +              capabilities = mkOption {
> +                type = types.listOf types.str;
> +                default = ["HT40" "HT40-" "SHORT-GI-20" "SHORT-GI-40"];

From matrix: We do.
