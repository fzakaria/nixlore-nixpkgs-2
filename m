From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Sun, 09 Jan 2022 15:02:59 +0000
Message-ID: <151357.rc780792672@nixpkgs.nixlore.dev>
In-Reply-To: <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev> <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#discussion_r780792672
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "alsa-plugins";
> -  version = "1.2.5";
> +  version = "1.2.6";
>  
>    src = fetchurl {
>      url = "mirror://alsa/plugins/${pname}-${version}.tar.bz2";
> -    sha256 = "086z2g2f95570vfvp9d5bakib4k18fb4bszf3lgx3j6j6f2gkvj2";
> +    sha256 = "BogYpLVdjAKdqgABXYU9RRE/VrIkt8ZOHhF5iMglsqA=";

```suggestion
    hash = "sha256-BogYpLVdjAKdqgABXYU9RRE/VrIkt8ZOHhF5iMglsqA=";
```
