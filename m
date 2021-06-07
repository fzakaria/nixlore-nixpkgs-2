From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.13.1 -> 2.1
Date: Mon, 07 Jun 2021 11:26:05 +0000
Message-ID: <126050.rc646501159@nixpkgs.nixlore.dev>
In-Reply-To: <126050.patch.59adc6c5387c@nixpkgs.nixlore.dev>
References: <126050@nixpkgs.nixlore.dev> <126050.patch.59adc6c5387c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126050#discussion_r646501159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -10,14 +13,16 @@
> [...]
>    pname = "shared-mime-info";
> -  version = "1.13.1";
> +  version = "2.1";
>  
>    src = fetchurl {
> -    url = "https://gitlab.freedesktop.org/xdg/${pname}/uploads/5349e18c86eb96eee258a5c1f19122d0/${pname}-${version}.tar.xz";
> -    sha256 = "1bic8z5nz08qxv1x6zlxnx2j4cmlzm12kygrn3rrh1djqxdhma3f";
> +    url = "https://gitlab.freedesktop.org/xdg/${pname}/uploads/0ee50652091363ab0d17e335e5e74fbe/${pname}-${version}.tar.xz";

```suggestion
    url = "https://gitlab.freedesktop.org/xdg/shared-mime-info/uploads/0ee50652091363ab0d17e335e5e74fbe/shared-mime-info-${version}.tar.xz";
```
Also why is this not using fetchFromGitLab?
