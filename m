From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Thu, 28 Sep 2023 11:19:35 +0000
Message-ID: <257400.rc1339966584@nixpkgs.nixlore.dev>
In-Reply-To: <257400.patch.21fed88e1cf2@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev> <257400.patch.21fed88e1cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#discussion_r1339966584
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/deepin-desktop-schemas/default.nix b/pkgs/desktops/deepin/go-package/deepin-desktop-schemas/default.nix
> @@ -1,25 +1,22 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-MboNj0zC3azavDUsmeNNafCcUa0GeoySl610+WOtNww=";
> +    hash = "sha256-lvAY0CJ+EohMK16fwIkB7Jq7gTpMhDimPYs9b/IklA4=";
>    };
>  
> -  nativeBuildInputs = [ glib ];
> -  buildInputs = [ go-lib ];
> +  vendorSha256 = "sha256-q6ugetchJLv2JjZ9+nevUI0ptizh2V+6SByoY/eFJJQ=";

```suggestion
  vendorHash = "sha256-q6ugetchJLv2JjZ9+nevUI0ptizh2V+6SByoY/eFJJQ=";
```
