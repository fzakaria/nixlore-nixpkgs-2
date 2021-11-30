From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] z3: use cmake build system
Date: Tue, 30 Nov 2021 19:41:53 +0000
Message-ID: <147853.rc759604062@nixpkgs.nixlore.dev>
In-Reply-To: <147853.patch.e85edde991e8@nixpkgs.nixlore.dev>
References: <147853@nixpkgs.nixlore.dev> <147853.patch.e85edde991e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147853#discussion_r759604062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -29,43 +28,20 @@ stdenv.mkDerivation rec {
> [...]
> +        -DZ3_INSTALL_JAVA_BINDINGS=True
> +       ''
> +  ;
>  
> -  outputs = [ "out" "lib" "dev" "python" ]
> -    ++ optional javaBindings "java"
> -    ++ optional ocamlBindings "ocaml";
> +  outputs = [ "out" "lib" "dev" ] ;

```suggestion
  outputs = [ "out" "lib" "dev" ];
```
