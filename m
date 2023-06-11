From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Sun, 11 Jun 2023 15:57:50 +0000
Message-ID: <237199.rc1225854100@nixpkgs.nixlore.dev>
In-Reply-To: <237199.rc1225841545@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev> <237199.rc1225841545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#discussion_r1225854100
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -64,11 +64,9 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  # Use shared libraries to decrease size
> -  buildFlags = [ "shared" ];
> -
>    makeFlags = [
>      "prefix=$(out)"
> +    "shared=yes"

Let's not worry about that for now then
