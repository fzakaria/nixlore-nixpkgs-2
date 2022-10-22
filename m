From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Update dependencies for Coccinelle
Date: Sat, 22 Oct 2022 16:36:54 +0000
Message-ID: <197184.rc1002526835@nixpkgs.nixlore.dev>
In-Reply-To: <197184.patch.a028e1dc9634@nixpkgs.nixlore.dev>
References: <197184@nixpkgs.nixlore.dev> <197184.patch.a028e1dc9634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197184#discussion_r1002526835
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "pyml";
> -  version = "20220615";
> +  version = "20220905";
>  
>    src = fetchFromGitHub {
>      owner  = "thierry-martinez";
>      repo   = pname;

```suggestion
    repo   = "pyml";
```
