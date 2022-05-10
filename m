From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add meta.mainProgram to many packages
Date: Tue, 10 May 2022 04:14:18 +0000
Message-ID: <172228.rc868795916@nixpkgs.nixlore.dev>
In-Reply-To: <172228.patch.04d43a5365ed@nixpkgs.nixlore.dev>
References: <172228@nixpkgs.nixlore.dev> <172228.patch.04d43a5365ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172228#discussion_r868795916
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
> @@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
>      description = "An OCaml module implementing 128 bits universally unique identifiers version 3, 5 (name based with MD5, SHA-1 hashing) and 4 (random based) according to RFC 4122";
>      homepage = "https://erratique.ch/software/uuidm";
>      license = licenses.bsd3;
> -    platforms = ocaml.meta.platforms or [];
>      maintainers = [ maintainers.maurer ];
> +    mainProgram = "uuidtrip";
> +    platforms = ocaml.meta.platforms or [];

```suggestion
    platforms = ocaml.meta.platforms;
```
