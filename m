From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.eio:_init_at_0.10;_mtime:_1.4.0_?= =?utf-8?q?=E2=86=92_2.0.0;_iomux_init_at_0.3;_domain-local-await:_init_at?= =?utf-8?q?_0.2.0?=
Date: Sat, 20 May 2023 11:46:24 +0000
Message-ID: <230270.rc1199601782@nixpkgs.nixlore.dev>
In-Reply-To: <230270@nixpkgs.nixlore.dev>
References: <230270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230270#discussion_r1199601782
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -19,6 +19,10 @@ let
>        minimalOcamlVersion = "4.08.1";
>        doCheck = true;
>  
> +      # Allow conflicting mtime in findlib
> +      # note(ulrikstrid): I can't find where mtime 2 comes from

`opium`.
