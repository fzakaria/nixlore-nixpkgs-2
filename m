From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Fri, 04 Mar 2022 11:02:56 +0000
Message-ID: <162745.rc819475244@nixpkgs.nixlore.dev>
In-Reply-To: <162745@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r819475244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.7.1_cvs7_707767e";
>  
>    src = fetchFromGitHub {
>      owner = "astrada";
>      repo = "ocamlfuse";
> -    rev = "e35e76bee3b06806256b5bfca108b7697267cd5c";
> -    sha256 = "1v9g0wh7rnjkrjrnw50145g6ry38plyjs8fq8w0nlzwizhf3qhff";
> +    rev = "707767e142574a017525afcef4e4929b1bc3fecd";

```suggestion
    rev = "v${version}";
```
