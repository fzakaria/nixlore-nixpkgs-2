From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poppler: 21.05.0 -> 21.06.01
Date: Wed, 23 Jun 2021 11:21:45 +0000
Message-ID: <127832.rc657000181@nixpkgs.nixlore.dev>
In-Reply-To: <127832.patch.004970b1524a@nixpkgs.nixlore.dev>
References: <127832@nixpkgs.nixlore.dev> <127832.patch.004970b1524a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127832#discussion_r657000181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -1,44 +1,46 @@
> [...]
> +, pkg-config
> +, scribusUnstable
> +, texlive
> +, zlib
>  , withData ? true, poppler_data
>  , qt5Support ? false, qtbase ? null
>  , introspectionSupport ? false, gobject-introspection ? null
>  , utils ? false, nss ? null

```suggestion
, qt5Support ? false, qtbase
, introspectionSupport ? false, gobject-introspection
, utils ? false, nss
```
