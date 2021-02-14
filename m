From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Sun, 14 Feb 2021 14:26:22 +0000
Message-ID: <110184.rc575816487@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.ebdf6ffa90a6@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.ebdf6ffa90a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r575816487
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/default.nix b/pkgs/development/ocaml-modules/git/default.nix
> @@ -2,26 +2,31 @@
> [...]
> -    sha256 = "1ppllv65vrkfrmx46aiq5879isffcjmg92z9rv2kh92a83h4lqax";
> +    sha256 = "14rq7h1n5v2n0507ycbac8sq21xnzhgirxmlmqv4j5k3aajdcj16";
>    };
>  
>    propagatedBuildInputs = [
>      angstrom astring checkseum cstruct decompress digestif encore duff fmt fpath
> -    hex ke logs lru ocaml_lwt ocamlgraph ocplib-endian uri rresult stdlib-shims
> +    hex ke logs lru ocaml_lwt ocamlgraph ocplib-endian uri rresult

```suggestion
    ke logs lwt ocamlgraph uri rresult
```
