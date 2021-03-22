From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.janeStreet{,_0_9_0}: join the ocamlPackages fix point, allowing overriding to work as expected
Date: Mon, 22 Mar 2021 00:17:23 +0000
Message-ID: <113696.rc598362928@nixpkgs.nixlore.dev>
In-Reply-To: <113696.patch.1a448090b9ce@nixpkgs.nixlore.dev>
References: <113696@nixpkgs.nixlore.dev> <113696.patch.1a448090b9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696#discussion_r598362928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.12.nix b/pkgs/development/ocaml-modules/janestreet/0.12.nix
> @@ -1,13 +1,10 @@
> [...]
>  }:
>  
> -rec {
> +with self;
> +
> +{
>  
>    ocaml-compiler-libs = janePackage {

```suggestion
with self; {
  ocaml-compiler-libs = janePackage {
```
