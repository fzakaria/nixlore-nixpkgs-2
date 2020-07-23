From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make -nostdinc work as intended
Date: Thu, 23 Jul 2020 00:21:40 +0000
Message-ID: <91974.rc459154693@nixpkgs.nixlore.dev>
In-Reply-To: <91974.rc458953235@nixpkgs.nixlore.dev>
References: <91974@nixpkgs.nixlore.dev> <91974.rc458953235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91974#discussion_r459154693
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -287,7 +287,7 @@ stdenv.mkDerivation {
>      + optionalString (libc != null) (''
>        touch "$out/nix-support/libc-cflags"

I was touching them whether or not it was needed to make this blindly obvious, but yes I suppose since this is in the same `''...''` it is already pretty obvious.
