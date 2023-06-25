From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacer: 0.1.7 -> 0.1.8
Date: Sun, 25 Jun 2023 19:22:51 +0000
Message-ID: <239793.rc1241268739@nixpkgs.nixlore.dev>
In-Reply-To: <239793.patch.60beed2c8508@nixpkgs.nixlore.dev>
References: <239793@nixpkgs.nixlore.dev> <239793.patch.60beed2c8508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239793#discussion_r1241268739
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spacer/default.nix b/pkgs/tools/misc/spacer/default.nix
> @@ -5,16 +5,16 @@
> [...]
> +    hash = "sha256-F2PrBlS9uL6BQtjNNabCpl3ofavsUGlBy/Hotm42Oec=";
>    };
>  
> -  cargoHash = "sha256-z7igJc8HHqpiY2an4hFWoZElwgF5NUA+TFPqxuowC/w=";
> +  cargoHash = "sha256-aeXvqgSKRvm9W6sc5XCkwhMYUncj8pEPyQpYQr+fj7Y=";
>  
>    # Cargo.lock is outdated
>    preConfigure = ''

I think this `preConfigure` is not needed anymore. Would you mind removing it?
