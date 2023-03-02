From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 17:05:23 +0000
Message-ID: <218870.rc1123441813@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.84eea85ad99a@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.84eea85ad99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123441813
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/import/database/sqlite.lisp b/pkgs/development/lisp-modules/import/database/sqlite.lisp
> @@ -0,0 +1,176 @@
> [...]
> +   "clml.blas.hompack"
> +   ;; Fails on SBCL due to heap exhaustion
> +   "magicl"
> +   ;; Probably missing dependency in QL data
> +   "mcclim-bezier"
> +   ;; Missing dependency on c2ffi cffi extension
> +   "hu.dwim.zlib"
> +   ;; Missing libgvc.so native library

Well, it is in `graphviz`, will it work if we pass it?
