From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Thu, 15 Apr 2021 22:05:31 +0000
Message-ID: <113716.rc614420331@nixpkgs.nixlore.dev>
In-Reply-To: <113716.patch.84670bf68126@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev> <113716.patch.84670bf68126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#discussion_r614420331
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -47,6 +51,16 @@ in {
>          description = "Force a specific wpa_supplicant driver.";
>        };
>  
> +      allowDeclarativeAndImperativeNetworks = mkEnableOption "support for imperative & declarative networks" // {
> +        description = ''

Is `default = false` needed here?
