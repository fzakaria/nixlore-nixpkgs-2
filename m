From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Wed, 08 Jul 2020 07:14:51 +0000
Message-ID: <92675.rc451330944@nixpkgs.nixlore.dev>
In-Reply-To: <92675@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#discussion_r451330944
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/ppx-yojson-conv-lib.nix b/pkgs/development/ocaml-modules/janestreet/ppx-yojson-conv-lib.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildDunePackage, fetchFromGitHub, yojson }:

`stdenv` is not needed: `lib` is enough.
