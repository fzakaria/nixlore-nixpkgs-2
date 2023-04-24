From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CR50 TPM found on chromebooks
Date: Mon, 24 Apr 2023 16:01:26 +0000
Message-ID: <227912.rc1175500294@nixpkgs.nixlore.dev>
In-Reply-To: <227912.rc1174933414@nixpkgs.nixlore.dev>
References: <227912@nixpkgs.nixlore.dev> <227912.rc1174933414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227912#discussion_r1175500294
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1023,6 +1023,8 @@ let
>        CROS_EC_ISHTP = module;
>  
>        CROS_KBD_LED_BACKLIGHT = module;
> +
> +      TCG_TIS_SPI_CR50 = yes;

Thank you!
