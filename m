From: "david-sawatzke" <david-sawatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxcso: init at 1.12.0
Date: Sun, 31 May 2020 15:02:46 +0000
Message-ID: <89249.rc432955721@nixpkgs.nixlore.dev>
In-Reply-To: <89249.rc432951386@nixpkgs.nixlore.dev>
References: <89249@nixpkgs.nixlore.dev> <89249.rc432951386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89249#discussion_r432955721
X-GitHub-Login: david-sawatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/maxcso/default.nix b/pkgs/tools/archivers/maxcso/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, libuv, lz4, zlib }:
> +
> +with stdenv.lib;

Thanks, done
