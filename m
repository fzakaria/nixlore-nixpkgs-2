From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd: 2.9 -> 2.10; wpa_supplicant: 2.9 -> 2.10
Date: Mon, 17 Jan 2022 09:28:51 +0000
Message-ID: <155266.rc785778446@nixpkgs.nixlore.dev>
In-Reply-To: <155266.patch.738ff6b30cf2@nixpkgs.nixlore.dev>
References: <155266@nixpkgs.nixlore.dev> <155266.patch.738ff6b30cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155266#discussion_r785778446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -8,45 +8,16 @@
> [...]
>  
>    patches = [
> -    (fetchurl {
> -      name = "CVE-2019-16275.patch";
> -      url = "https://w1.fi/security/2019-7/0001-AP-Silently-ignore-management-frame-from-unexpected-.patch";
> -      sha256 = "15xjyy7crb557wxpx898b5lnyblxghlij0xby5lmj9hpwwss34dz";
> -    })
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
