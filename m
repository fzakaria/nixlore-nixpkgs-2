From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocaml-ng.ocamlPackages=5F4=5F12.ocaml:_4.12.0~?= =?utf-8?q?=CE=B11_=E2=86=92_4.12.0~=CE=B12?=
Date: Thu, 03 Dec 2020 13:12:47 +0000
Message-ID: <105664.rc535215055@nixpkgs.nixlore.dev>
In-Reply-To: <105664.patch.644be6c4ea19@nixpkgs.nixlore.dev>
References: <105664@nixpkgs.nixlore.dev> <105664.patch.644be6c4ea19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105664#discussion_r535215055
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/4.12.nix b/pkgs/development/compilers/ocaml/4.12.nix
> @@ -1,9 +1,9 @@
> [...]
>    major_version = "4";
>    minor_version = "12";
> -  patch_version = "0-alpha1";
> +  patch_version = "0-alpha2";
>    src = fetchTarball {
> -    url = "http://caml.inria.fr/pub/distrib/ocaml-4.12/ocaml-4.12.0~alpha1.tar.xz";
> -    sha256 = "1p9nnj7l43b697b6bm767znbf1h0s2lyc1qb8izr1vfpsmnm11ws";
> +    url = "http://caml.inria.fr/pub/distrib/ocaml-4.12/ocaml-4.12.0~alpha2.tar.xz";

If you make this a recursive set, you could auto-generate the URL, probably.

```suggestion
    url = "http://caml.inria.fr/pub/distrib/ocaml-${major_version}.${minor_version}/ocaml-${major_version}.${minor_version}.${patch_version}.tar.xz";
```
