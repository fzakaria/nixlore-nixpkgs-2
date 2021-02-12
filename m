From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Fri, 12 Feb 2021 16:54:37 +0000
Message-ID: <110184.rc575363622@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.b0dda865e356@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.b0dda865e356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r575363622
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/carton/default.nix b/pkgs/development/ocaml-modules/carton/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    psq
> +    fmt
> +    digestif
> +    mmap
> +    result
> +    rresult
> +    fpath
> +    bos

These libraries need not be propagated.
