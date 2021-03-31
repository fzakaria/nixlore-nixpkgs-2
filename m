From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/all-firmware: fix eval with allowAliases set to false
Date: Wed, 31 Mar 2021 08:34:50 +0000
Message-ID: <118129.rc604701730@nixpkgs.nixlore.dev>
In-Reply-To: <118129.rc604700391@nixpkgs.nixlore.dev>
References: <118129@nixpkgs.nixlore.dev> <118129.rc604700391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118129#discussion_r604701730
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -49,7 +49,7 @@ in {
>          rt5677-firmware
>          rtl8723bs-firmware
>          rtl8761b-firmware
> -        rtlwifi_new-firmware
> +        rtw88-firmware

I guess this only happens when `nixpkgs.config.allowAliases = false;` is set.
