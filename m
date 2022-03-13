From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Sun, 13 Mar 2022 19:42:05 +0000
Message-ID: <153275.rc825494766@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.a4e5e1edd132@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.a4e5e1edd132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r825494766
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Move installed tests to a separate output
>      ./installed-tests-path.patch
> +    # Allow for multiple loader.cache files specified in $GDK_PIXBUF_MODULE_FILE, delimited by ":"
> +    ./multiple-module-files.patch

Could this be submitted upstream? That way we could get some upstream reviews for it.
