From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Wed, 05 Jan 2022 16:55:03 +0000
Message-ID: <151357.rc778980924@nixpkgs.nixlore.dev>
In-Reply-To: <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev> <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#discussion_r778980924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-ucm-conf/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-ucm-conf/default.nix
> @@ -1,12 +1,12 @@
> [...]
> +  pname = "alsa-ucm-conf";
> +  version = "1.2.6.3";
>  
>    src = fetchurl {
> -    url = "mirror://alsa/lib/${name}.tar.bz2";
> -    sha256 = "sha256-WEGkRBZty/R523UTA9vDVW9oUIWsfgDwyed1VnYZXZc=";
> +    url = "mirror://alsa/lib/${pname}-${version}.tar.bz2";
> +    sha256 = "uKA6o4emJKL2XtwgG/d3QhGQtgUpqSCHZGgjr72Wxc0=";

```suggestion
    hash = "sha256-uKA6o4emJKL2XtwgG/d3QhGQtgUpqSCHZGgjr72Wxc0=";
```
