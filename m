From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Sun, 28 Mar 2021 21:15:03 +0000
Message-ID: <117902.rc602933524@nixpkgs.nixlore.dev>
In-Reply-To: <117902.patch.331bfb7e2b74@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev> <117902.patch.331bfb7e2b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#discussion_r602933524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-custom-hash-table.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-custom-hash-table.nix
> @@ -0,0 +1,25 @@
> +args @ { fetchurl, ... }:
> +rec {
> +  baseName = ''cl-custom-hash-table'';
> +  version = ''20201220-git'';

Please use " for single line strings.
