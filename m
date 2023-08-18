From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 1.12.2 -> 2.0.0, yyjson: init at 0.7.0
Date: Fri, 18 Aug 2023 23:38:08 +0000
Message-ID: <249428.rc1298932594@nixpkgs.nixlore.dev>
In-Reply-To: <249428.rc1298616079@nixpkgs.nixlore.dev>
References: <249428@nixpkgs.nixlore.dev> <249428.rc1298616079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249428#discussion_r1298932594
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -40,15 +42,23 @@
> [...]
>      repo = "fastfetch";
>      rev = finalAttrs.version;
> -    hash = "sha256-l9fIm7+dBsOqGoFUYtpYESAjDy3496rDTUDQjbNU4U0=";
> +    hash = "sha256-mXbkzPlX1OsK+ahUSJWktV5D7Mo2zkhXgXP54QjbIR4=";
>    };
>  
> +  patches = [
> +    # Don't fetch yyjson.

Looks like the next version will be [vendoring `yyjson` instead](https://github.com/fastfetch-cli/fastfetch/tree/dev/src/3rdparty/yyjson), I opened https://github.com/fastfetch-cli/fastfetch/issues/525.
