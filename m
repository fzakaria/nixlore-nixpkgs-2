From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Fri, 29 Jul 2022 01:11:24 +0000
Message-ID: <176839.rc932788415@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.bf74baa87a65@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.bf74baa87a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r932788415
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -1,22 +1,15 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/linux-hotplug/fxload-${lib.replaceStrings ["."] ["_"] version}.tar.gz";
> -    sha256 = "1hql93bp3dxrv1p67nc63xsbqwljyynm997ysldrc3n9ifi6s48m";
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/fx3load/code.git";
> +    rev = "31e12677df5d4ab0fdd38c8e47fe5fde82fd4b85";
> +    sha256 = "sha256-aHG0fBXhglPk5z8CVhuNefkQbJuicEBf1/zx2vh2F+8=";
>    };

```suggestion
  src = fetchurl {
    url = "mirror://sourceforge/fx3load/fx3load.tgz";
    sha256 = "sha256-VaK5u0F4R6rg/OubYQ1LliHvyzQOhPbA/3ZiNq1bQug=";
  };
```
