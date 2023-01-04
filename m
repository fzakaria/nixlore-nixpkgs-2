From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.tar:_2.0.1_=E2=86=92_2.2.2?=
Date: Wed, 04 Jan 2023 13:09:33 +0000
Message-ID: <209021.rc1061466040@nixpkgs.nixlore.dev>
In-Reply-To: <209021.patch.5307f198f012@nixpkgs.nixlore.dev>
References: <209021@nixpkgs.nixlore.dev> <209021.patch.5307f198f012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209021#discussion_r1061466040
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tar/default.nix b/pkgs/development/ocaml-modules/tar/default.nix
> @@ -1,40 +1,38 @@
> [...]
> -    ppx_tools
> +    ppx_cstruct
>    ];
>  
>    doCheck = true;
>  
>    meta = {
>      description = "Decode and encode tar format files from Unix";

While we're at it we can fix my bad description
```suggestion
    description = "Decode and encode tar format files in pure OCaml";
```
