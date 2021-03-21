From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 21 Mar 2021 03:46:51 +0000
Message-ID: <112147.rc598215602@nixpkgs.nixlore.dev>
In-Reply-To: <112147.patch.0de0287bff3f@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.patch.0de0287bff3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r598215602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
> @@ -70,36 +70,34 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  mesonFlags = [
> +    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
> +  ];
> +
>    preInstall = ''
>      rm -rfv $out

```suggestion
    rm -rv $out
```
