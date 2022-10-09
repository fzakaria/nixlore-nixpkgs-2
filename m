From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elinks: use xorg.* packages directly instead of xlibsWrapper indirection
Date: Sun, 09 Oct 2022 15:19:04 +0000
Message-ID: <195222.rc990801688@nixpkgs.nixlore.dev>
In-Reply-To: <195222.rc990781798@nixpkgs.nixlore.dev>
References: <195222@nixpkgs.nixlore.dev> <195222.rc990781798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195222#discussion_r990801688
X-GitHub-Login: trofi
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

I had no idea it was an option. Switched to `libX11`.
