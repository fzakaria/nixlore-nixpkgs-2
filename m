From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Wed, 05 Jan 2022 16:53:28 +0000
Message-ID: <151357.rc778979717@nixpkgs.nixlore.dev>
In-Reply-To: <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev> <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#discussion_r778979717
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix
> @@ -7,24 +7,15 @@
> [...]
>    pname = "alsa-lib";
> -  version = "1.2.5.1";
> +  version = "1.2.6.1";
>  
>    src = fetchurl {
>      url = "mirror://alsa/lib/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-YoQh2VDOyvI03j+JnVIMCmkjMTyWStdR/6wIHfMxQ44=";
> +    sha256 = "rVgpk9Us21+xWaC+q2CmrFfqsMwb34XcTbbWGX8CMz8=";

```suggestion
    hash = "sha256-rVgpk9Us21+xWaC+q2CmrFfqsMwb34XcTbbWGX8CMz8=";
```
