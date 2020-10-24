From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: use shared libslirp instead of vendored
Date: Sat, 24 Oct 2020 23:53:16 +0000
Message-ID: <101608.rc511526924@nixpkgs.nixlore.dev>
In-Reply-To: <101608.rc511525488@nixpkgs.nixlore.dev>
References: <101608@nixpkgs.nixlore.dev> <101608.rc511525488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101608#discussion_r511526924
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
>    buildInputs =
>      [ zlib glib perl pixman
>        vde2 texinfo makeWrapper lzo snappy
> -      gnutls nettle curl
> +      gnutls nettle curl libslirp

Yeah that is reasonable. This actually also shrinks the closure by 0.1MB ;)
