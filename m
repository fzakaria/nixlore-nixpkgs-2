From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd, wpa_supplicant: Enable 802.11ax (Wi-Fi 6) support
Date: Sun, 11 Jun 2023 16:55:41 +0000
Message-ID: <237190.rc1225866224@nixpkgs.nixlore.dev>
In-Reply-To: <237190.rc1225858516@nixpkgs.nixlore.dev>
References: <237190@nixpkgs.nixlore.dev> <237190.rc1225858516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237190#discussion_r1225866224
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
>      CONFIG_HS20=y
>      CONFIG_HT_OVERRIDES=y
>      CONFIG_IEEE80211AC=y
> +    CONFIG_IEEE80211AX=y

Not in 2.10 https://w1.fi/cgit/hostap/tree/wpa_supplicant/defconfig?h=hostap_2_10
