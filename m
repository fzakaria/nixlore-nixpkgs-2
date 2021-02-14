From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Sun, 14 Feb 2021 15:04:38 +0000
Message-ID: <110184.rc575821251@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.e27fbc8536b0@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.e27fbc8536b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r575821251
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/unix.nix b/pkgs/development/ocaml-modules/irmin/unix.nix
> @@ -1,7 +1,7 @@
>  { lib, buildDunePackage
> -, checkseum, cmdliner, git-unix, yaml
> -, irmin, irmin-fs, irmin-git, irmin-graphql, irmin-http, irmin-mem, irmin-pack, irmin-watcher
> -, irmin-test
> +, checkseum, cmdliner, git-unix, yaml, fpath
> +, irmin, irmin-fs, irmin-git, irmin-graphql, irmin-http
> +, irmin-pack, irmin-watcher, irmin-test

```suggestion
, irmin-pack, irmin-watcher, irmin-test, git-cohttp-unix
```
