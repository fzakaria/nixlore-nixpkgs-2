From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos/wireless: make wireless.interfaces mandatory"
Date: Mon, 07 Jun 2021 22:42:13 +0000
Message-ID: <126075.rc646988068@nixpkgs.nixlore.dev>
In-Reply-To: <126075.patch.be01320a6c39@nixpkgs.nixlore.dev>
References: <126075@nixpkgs.nixlore.dev> <126075.patch.be01320a6c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126075#discussion_r646988068
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -40,7 +40,8 @@ in {
>          default = [];
>          example = [ "wlan0" "wlan1" ];
>          description = ''
> -          The interfaces <command>wpa_supplicant</command> will use.
> +          The interfaces <command>wpa_supplicant</command> will use. If empty, it will
> +          automatically use all wireless interfaces.

Can you document that this isn't a good idea here?
