From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd, wpa_supplicant: Enable 802.11ax (Wi-Fi 6) support
Date: Sun, 11 Jun 2023 16:15:59 +0000
Message-ID: <237190.rc1225858516@nixpkgs.nixlore.dev>
In-Reply-To: <237190.patch.166b95a53617@nixpkgs.nixlore.dev>
References: <237190@nixpkgs.nixlore.dev> <237190.patch.166b95a53617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237190#discussion_r1225858516
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
>      CONFIG_HS20=y
>      CONFIG_HT_OVERRIDES=y
>      CONFIG_IEEE80211AC=y
> +    CONFIG_IEEE80211AX=y

This is unneeded, it is already enabled by default [wpa_supplicant](https://w1.fi/cgit/hostap/tree/wpa_supplicant/defconfig#n487)
