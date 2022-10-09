From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elinks: use xorg.* packages directly instead of xlibsWrapper indirection
Date: Sun, 09 Oct 2022 12:20:09 +0000
Message-ID: <195222.rc990781798@nixpkgs.nixlore.dev>
In-Reply-To: <195222.patch.142aaffe34e6@nixpkgs.nixlore.dev>
References: <195222@nixpkgs.nixlore.dev> <195222.patch.142aaffe34e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195222#discussion_r990781798
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [
> -    ncurses xlibsWrapper bzip2 zlib brotli zstd xz
> +    ncurses xorg.libX11 bzip2 zlib brotli zstd xz

Why not to use libX11 directly?
