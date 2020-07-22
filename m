From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make -nostdinc work as intended
Date: Wed, 22 Jul 2020 20:28:37 +0000
Message-ID: <91974.rc459063447@nixpkgs.nixlore.dev>
In-Reply-To: <91974.rc458953235@nixpkgs.nixlore.dev>
References: <91974@nixpkgs.nixlore.dev> <91974.rc458953235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91974#discussion_r459063447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -287,7 +287,7 @@ stdenv.mkDerivation {
>      + optionalString (libc != null) (''
>        touch "$out/nix-support/libc-cflags"

Ok, but what difference does it make? `>> $out/nix-support/libc-crt1-cflags` should always create this file no?
