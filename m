From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] StarUML: 2.8.1 -> 4.0.1
Date: Wed, 25 Aug 2021 12:03:30 +0000
Message-ID: <135599.rc695684229@nixpkgs.nixlore.dev>
In-Reply-To: <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev> <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599#discussion_r695684229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
> @@ -30,25 +40,23 @@ stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $out/bin/staruml \
> +      --prefix LD_LIBRARY_PATH : $out/lib:${LD_LIBRARY_PATH}
>    '';
>  
>    meta = with lib; {
>      description = "A sophisticated software modeler";
>      homepage = "https://staruml.io/";
>      license = licenses.unfree;

```suggestion
    license = licenses.unfree;
    maintainers = with maintainers; [ ];
```
