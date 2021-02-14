From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Sun, 14 Feb 2021 14:34:29 +0000
Message-ID: <110184.rc575817519@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.ebdf6ffa90a6@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.ebdf6ffa90a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r575817519
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/default.nix b/pkgs/development/ocaml-modules/git/default.nix
> @@ -2,26 +2,31 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [
>      angstrom astring checkseum cstruct decompress digestif encore duff fmt fpath
> -    hex ke logs lru ocaml_lwt ocamlgraph ocplib-endian uri rresult stdlib-shims
> +    hex ke logs lru ocaml_lwt ocamlgraph ocplib-endian uri rresult
> +    result bigstringaf optint mirage-flow domain-name emile
> +    mimic carton carton-lwt carton-git ipaddr psq crowbar

```suggestion
    mimic carton carton-lwt carton-git ipaddr psq
```
