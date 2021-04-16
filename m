From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-org: 1.4.0 -> 1.5.0
Date: Fri, 16 Apr 2021 05:13:27 +0000
Message-ID: <119549.rc614564371@nixpkgs.nixlore.dev>
In-Reply-To: <119549.rc614240469@nixpkgs.nixlore.dev>
References: <119549@nixpkgs.nixlore.dev> <119549.rc614240469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119549#discussion_r614564371
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/go-org/default.nix b/pkgs/applications/misc/go-org/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "niklasfasching";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-nMZzRbu3lxunIlnnmb49Ljt8oSiYpj+8gZ0u/OFRRDM=";
> +    sha256 = "sha256-Wp8WEfRcrtn+VdcbehYcOJI5FkPQiyo6nLsTDvR7riE=";
>    };
>  
>    vendorSha256 = "sha256-njx89Ims7GZql8sbVmH/E9gM/ONRWiPRLVs+FzsCSzI=";

I checked by substituting empty value and it still returned the same.
