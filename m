From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.dolmen:_0.2_=E2=86=92_0.6?=
Date: Mon, 02 Aug 2021 08:42:40 +0000
Message-ID: <132384.rc680785127@nixpkgs.nixlore.dev>
In-Reply-To: <132384.patch.da4eadf38424@nixpkgs.nixlore.dev>
References: <132384@nixpkgs.nixlore.dev> <132384.patch.da4eadf38424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132384#discussion_r680785127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dolmen/default.nix b/pkgs/development/ocaml-modules/dolmen/default.nix
> @@ -1,27 +1,30 @@
> [...]
>  
> -  createFindlibDestdir = true;
> +  doCheck = true;
>  
>    meta = {
>      description = "An OCaml library providing clean and flexible parsers for input languages";
>      license = lib.licenses.bsd2;
>      maintainers = [ lib.maintainers.vbgl ];

```suggestion
  meta = with lib; {
    description = "An OCaml library providing clean and flexible parsers for input languages";
    license = licenses.bsd2;
    maintainers = [ maintainers.vbgl ];
```
