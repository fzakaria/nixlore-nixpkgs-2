From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] djvulibre: move librsvg to nativeBuildInputs
Date: Fri, 15 Jul 2022 13:48:19 +0000
Message-ID: <181469.rc922184025@nixpkgs.nixlore.dev>
In-Reply-To: <181469.patch.2b5b344788b5@nixpkgs.nixlore.dev>
References: <181469@nixpkgs.nixlore.dev> <181469.patch.2b5b344788b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181469#discussion_r922184025
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/djvulibre/default.nix b/pkgs/applications/misc/djvulibre/default.nix
> @@ -17,13 +17,18 @@ stdenv.mkDerivation rec {
> [...]
> +    librsvg
> +  ];
> +
>    buildInputs = [
>      libjpeg
>      libtiff
> -    librsvg
>      libiconv

```suggestion
    libiconv
    bash
```
