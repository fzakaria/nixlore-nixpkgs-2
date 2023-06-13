From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.eio:_init_at_0.10;_mtime:_1.4.0_?= =?utf-8?q?=E2=86=92_2.0.0;_iomux_init_at_0.3;_domain-local-await:_init_at?= =?utf-8?q?_0.2.0?=
Date: Tue, 13 Jun 2023 06:14:18 +0000
Message-ID: <230270.rc1227579553@nixpkgs.nixlore.dev>
In-Reply-To: <230270.rc1227568039@nixpkgs.nixlore.dev>
References: <230270@nixpkgs.nixlore.dev> <230270.rc1227568039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230270#discussion_r1227579553
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    mdx.bin
> +  ];
> +
> +  doCheck = true;
> +
> +  dontStrip = true;

Copied from some other file 😅 When I read this weekend I was thinking the same thing. Can remove.
