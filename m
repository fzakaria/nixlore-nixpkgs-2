From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 18:26:40 +0000
Message-ID: <222536.rc1225887177@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1225858832@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1225858832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1225887177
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

> @Tungsten842 I just re-checked and saw that your original your comment is wrong. You link to the wpa_supplicant defconfig, which is different from the hostapd defconfig. In hostapd almost nothing is enabled by default.

I linked both of them.
