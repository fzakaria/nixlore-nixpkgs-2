From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: Init ppx_cstubs at 0.6.1.1, add ppxlib 0.22.0, add ppx_deriving 5.2.1
Date: Sun, 07 Mar 2021 01:05:07 +0000
Message-ID: <115291.rc588953642@nixpkgs.nixlore.dev>
In-Reply-To: <115291.patch.61cb25ba9723@nixpkgs.nixlore.dev>
References: <115291@nixpkgs.nixlore.dev> <115291.patch.61cb25ba9723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115291#discussion_r588953642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
> @@ -1,15 +1,27 @@
> [...]
>  }:
>  
>  let params =
> -  if lib.versionAtLeast ppxlib.version "0.15"
> -  then {
> +  if lib.versionAtLeast ppxlib.version "0.20" then {
> +    version = "5.2.1";
> +    sha256 = "11h75dsbv3rs03pl67hdd3lbim7wjzh257ij9c75fcknbfr5ysz9";

```suggestion
    sha256 = "11h75dsbv3rs03pl67hdd3lbim7wjzh257ij9c75fcknbfr5ysz9";
    useOMP2 = true;
```
