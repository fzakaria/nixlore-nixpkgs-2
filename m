From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libpsl: 0.21.0 -> 0.21.1
Date: Tue, 16 Nov 2021 15:35:20 +0000
Message-ID: <146255.rc750397690@nixpkgs.nixlore.dev>
In-Reply-To: <146255.patch.30143527b002@nixpkgs.nixlore.dev>
References: <146255@nixpkgs.nixlore.dev> <146255.patch.30143527b002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146255#discussion_r750397690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -21,11 +21,11 @@ let
> [...]
>    pname = "libpsl";
> -  version = "0.21.0";
> +  version = "0.21.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/rockdaboot/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.lz";
> -    sha256 = "183hadbira0d2zvv8272lspy31dgm9x26z35c61s5axcd5wd9g9i";
> +    url = "https://github.com/rockdaboot/${pname}/releases/download/${version}/${pname}-${version}.tar.lz";

```suggestion
    url = "https://github.com/rockdaboot/libpsl/releases/download/${version}/libpsl-${version}.tar.lz";
```

way nicer link to visit
