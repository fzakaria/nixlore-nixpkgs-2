From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 1.5.3 -> 2.1.0
Date: Thu, 31 Dec 2020 01:19:12 +0000
Message-ID: <108002.rc550370781@nixpkgs.nixlore.dev>
In-Reply-To: <108002.patch.b43e3eaf2a4c@nixpkgs.nixlore.dev>
References: <108002@nixpkgs.nixlore.dev> <108002.patch.b43e3eaf2a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108002#discussion_r550370781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -2,24 +2,27 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0x3l3g0hgrrjh3ygmxr1pd3rd5589s07c7id35nvj76ch5b7gy63";
> +    sha256 = "0gh4zwz975x9kvqdmzs45f96rk99apay57jc68rc8c2xm7gfis58";
>    };
>  
>    sourceRoot = "source/libvmaf";
>  
>    nativeBuildInputs = [ meson ninja nasm ];

```suggestion
  nativeBuildInputs = [ meson ninja nasm ];

  mesonFlags = [ "-Denable_avx512=true" ];
```
