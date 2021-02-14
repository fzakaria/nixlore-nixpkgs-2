From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Sun, 14 Feb 2021 14:05:15 +0000
Message-ID: <110184.rc575813854@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.fb85eefcf57f@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.fb85eefcf57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r575813854
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/duff/default.nix b/pkgs/development/ocaml-modules/duff/default.nix
> @@ -1,24 +1,29 @@
> [...]
>      url = "https://github.com/mirage/duff/releases/download/v${version}/duff-v${version}.tbz";
> -    sha256 = "0bi081w4349cqc1n9jsjh1lrcqlnv3nycmvh9fniscv8lz1c0gjq";
> +    sha256 = "1lb67yxk93ifj94p1i3swjbnj5xy8j6xzs72bwvq6cffx5xykznm";
>    };
>  
> -  buildInputs = [ bos cmdliner fpath logs ] ++ lib.optional doCheck alcotest;
> -  propagatedBuildInputs = [ cstruct fmt ];
> +  propagatedBuildInputs = [ stdlib-shims bigarray-compat cstruct fmt ];

```suggestion
  propagatedBuildInputs = [ stdlib-shims bigarray-compat fmt ];
```
