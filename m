From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd: 2.9 -> 2.10; wpa_supplicant: 2.9 -> 2.10
Date: Tue, 18 Jan 2022 18:21:08 +0000
Message-ID: <155266.rc787033881@nixpkgs.nixlore.dev>
In-Reply-To: <155266.patch.90482284fa12@nixpkgs.nixlore.dev>
References: <155266@nixpkgs.nixlore.dev> <155266.patch.90482284fa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155266#discussion_r787033881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
> @@ -16,38 +16,8 @@ stdenv.mkDerivation rec {
>      (fetchurl {
>        # Note: fetchurl seems to be unhappy with openwrt git
>        # server's URLs containing semicolons. Using the github mirror instead.

Nit: Since we are not using the github link we could have also used fetchpatch.
