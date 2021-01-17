From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/tools: pkgconfig -> pkg-config (2)
Date: Sun, 17 Jan 2021 10:34:48 +0000
Message-ID: <109613.rc559142072@nixpkgs.nixlore.dev>
In-Reply-To: <109613.rc559141257@nixpkgs.nixlore.dev>
References: <109613@nixpkgs.nixlore.dev> <109613.rc559141257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109613#discussion_r559142072
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apk-tools/default.nix b/pkgs/tools/package-management/apk-tools/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>      "MANDIR=$(out)/share/man"
>      "DOCDIR=$(out)/share/doc/apk"
>      "INCLUDEDIR=$(out)/include"
> -    "PKGCONFIGDIR=$(out)/lib/pkgconfig"
> +    "PKGCONFIGDIR=$(out)/lib/pkg-config"

Thanks.
