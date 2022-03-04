From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Fri, 04 Mar 2022 11:02:28 +0000
Message-ID: <162745.rc819474887@nixpkgs.nixlore.dev>
In-Reply-To: <162745@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r819474887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildDunePackage {
>    pname = "ocamlfuse";
> -  version = "2.7.1_cvs6_e35e76b";
> +  version = "2.7.1_cvs7_707767e";

```suggestion
  version = "2.7.1_cvs7";
```
