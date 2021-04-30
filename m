From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 2019-08-26 -> v3.0.5
Date: Fri, 30 Apr 2021 13:07:43 +0000
Message-ID: <121266.rc623863122@nixpkgs.nixlore.dev>
In-Reply-To: <121266.patch.52365fe35ab0@nixpkgs.nixlore.dev>
References: <121266@nixpkgs.nixlore.dev> <121266.patch.52365fe35ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121266#discussion_r623863122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -2,16 +2,17 @@
> [...]
> -    sha256 = "1s48qpwybwh5pwqas2d1v2a7x4r97sm4hr9i4902r1d7h384bv17";
> +    rev = "v3.0.5";
> +    sha256 = "123ady2bi2dwbajy3pgv10l3g2pyhi5k31c1ii0zcrvl2qqhndck";
>    };
>  
> -  makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
> +  makeFlags =
> +    [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];

```suggestion
  makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
```
