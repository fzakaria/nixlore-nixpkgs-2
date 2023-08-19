From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] bluez: 5.66 -> 5.68
Date: Sat, 19 Aug 2023 21:24:52 +0000
Message-ID: <249584.rc1299269845@nixpkgs.nixlore.dev>
In-Reply-To: <249584.patch.cc70b57023f0@nixpkgs.nixlore.dev>
References: <249584@nixpkgs.nixlore.dev> <249584.patch.cc70b57023f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249584#discussion_r1299269845
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -23,11 +23,11 @@
> [...]
>    pname = "bluez";
> -  version = "5.66";
> +  version = "5.68";
>  
>    src = fetchurl {
>      url = "mirror://kernel/linux/bluetooth/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-Of6mS1kMlJKYSgwnqJ/CA+HNx0hmCG77j0aYZ3qytXQ=";
> +    sha256 = "sha256-/FBeZEXLV5pVys7mgh/nDWM5IVIgQ9MitpbeChdf+TM=";

```suggestion
    hash = "sha256-/FBeZEXLV5pVys7mgh/nDWM5IVIgQ9MitpbeChdf+TM=";
```
