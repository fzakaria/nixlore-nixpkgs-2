From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Sat, 05 Nov 2022 06:21:56 +0000
Message-ID: <199212.rc1014589330@nixpkgs.nixlore.dev>
In-Reply-To: <199212.patch.e262ec40c06c@nixpkgs.nixlore.dev>
References: <199212@nixpkgs.nixlore.dev> <199212.patch.e262ec40c06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199212#discussion_r1014589330
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,22 +9,14 @@ in
> [...]
>    pname = "android-tools";
> -  version = "31.0.3p1";
> +  version = "33.0.3";
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";

```suggestion
    hash = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";
```
