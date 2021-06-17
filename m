From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.27.3 -> 0.27.4
Date: Thu, 17 Jun 2021 11:52:51 +0000
Message-ID: <127172.rc653491871@nixpkgs.nixlore.dev>
In-Reply-To: <127172.patch.492e221ff921@nixpkgs.nixlore.dev>
References: <127172@nixpkgs.nixlore.dev> <127172.patch.492e221ff921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127172#discussion_r653491871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
> @@ -15,38 +15,17 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0d294yhcdw8ziybyd4rp5hzwknzik2sm0cz60ff7fljacv75bjpy";
> +    sha256 = "0m1x79q6i5fw3gr9k0dw0bbl7ym27g9vbmxiamks6yw028xqwc5a";
>    };
>  
> -  patches = [
> -    # Fix aarch64 build https://github.com/Exiv2/exiv2/pull/1271
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
