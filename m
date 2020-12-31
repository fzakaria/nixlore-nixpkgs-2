From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 1.5.3 -> 2.1.0
Date: Thu, 31 Dec 2020 01:19:17 +0000
Message-ID: <108002.rc550370790@nixpkgs.nixlore.dev>
In-Reply-To: <108002.patch.b43e3eaf2a4c@nixpkgs.nixlore.dev>
References: <108002@nixpkgs.nixlore.dev> <108002.patch.b43e3eaf2a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108002#discussion_r550370790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -2,24 +2,27 @@
> [...]
>    sourceRoot = "source/libvmaf";
>  
>    nativeBuildInputs = [ meson ninja nasm ];
>    outputs = [ "out" "dev" ];
> -  doCheck = true;
> +  doCheck = false;
> +
> +  mesonFlags = [ "-Denable_avx512=true" ];

```suggestion
```
