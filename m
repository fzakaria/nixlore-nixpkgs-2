From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Thu, 22 Jun 2023 06:40:45 +0000
Message-ID: <222536.rc1238065945@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1238065945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1283 @@
> [...]
> -          interface and do wireless networking. A simple access point will
> -          {option}`enable hostapd.wpa`,
> -          {option}`hostapd.wpaPassphrase`, and
> -          {option}`hostapd.ssid`, as well as DHCP on the wireless
> -          interface to provide IP addresses to the associated stations, and
> -          NAT (from the wireless interface to an upstream interface).
> -        '';
> +      package = mkOption {

Use mkPackageOption
