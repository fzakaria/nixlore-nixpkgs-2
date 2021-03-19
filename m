From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inchi: 1.05 -> 1.06
Date: Fri, 19 Mar 2021 22:19:47 +0000
Message-ID: <116963.rc598002530@nixpkgs.nixlore.dev>
In-Reply-To: <116963.patch.eb7c92cb5ee9@nixpkgs.nixlore.dev>
References: <116963@nixpkgs.nixlore.dev> <116963.patch.eb7c92cb5ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116963#discussion_r598002530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -36,9 +35,9 @@ stdenv.mkDerivation {
> [...]
>      mkdir -p $doc/share/
>  
> -    install -m 755 INCHI_API/bin/Linux/libinchi.so.1.05.00 $out/lib
> -    ln -s $out/lib/libinchi.so.1.05.00 $out/lib/libinchi.so.1
> -    ln -s $out/lib/libinchi.so.1.05.00 $out/lib/libinchi.so
> +    install -m 755 INCHI_API/bin/Linux/libinchi.so.1.06.00 $out/lib
> +    ln -s $out/lib/libinchi.so.1.06.00 $out/lib/libinchi.so.1
> +    ln -s $out/lib/libinchi.so.1.06.00 $out/lib/libinchi.so

```suggestion
    install -m 755 INCHI_API/bin/Linux/libinchi.so.${version}.00 $out/lib
    ln -s $out/lib/libinchi.so.${version}.00 $out/lib/libinchi.so.1
    ln -s $out/lib/libinchi.so.${version}.00 $out/lib/libinchi.so
```
