From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Wed, 14 Apr 2021 17:54:28 +0000
Message-ID: <118583.rc613457850@nixpkgs.nixlore.dev>
In-Reply-To: <118583.patch.0d082b464dcc@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev> <118583.patch.0d082b464dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#discussion_r613457850
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -47,6 +66,16 @@ in {
>          description = "Force a specific wpa_supplicant driver.";
>        };
>  
> +      scanOnLowSignal = mkOption {
> +        type = types.bool;
> +        default = true;

I think this should be disabled by default.
