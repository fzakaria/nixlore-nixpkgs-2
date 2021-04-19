From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Mon, 19 Apr 2021 23:29:54 +0000
Message-ID: <99063.rc616242315@nixpkgs.nixlore.dev>
In-Reply-To: <99063.rc602925087@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.rc602925087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r616242315
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/genomicsqlite/default.nix b/pkgs/development/libraries/genomicsqlite/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "sqlite_zstd_vfs";
> +    rev = "dadf93e";
> +    sha256 = "1aj2g52dy5j9wbmb2flcms36bsb1z3rjvva8f9dfdr5yg1hfvcx0";
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  pname = "GenomicSQLite";
> +  version = "0.4.0";

I've been unable to reach the maintainer via email (the issue tracker is disabled) so I think separating the packages won't be possible in the short term.
