From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-lsp: 1.14.2 -> 1.16.2
Date: Tue, 15 Aug 2023 09:51:06 +0000
Message-ID: <248825.rc1294399156@nixpkgs.nixlore.dev>
In-Reply-To: <248825.rc1294260229@nixpkgs.nixlore.dev>
References: <248825@nixpkgs.nixlore.dev> <248825.rc1294260229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248825#discussion_r1294399156
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
> @@ -7,41 +7,47 @@
>  , fetchurl
>  , lib
>  , ocaml
> +, version ? "1.16.2"

This is fine but the default value is wrong: it must be computed from the value of `ocaml.version`.
