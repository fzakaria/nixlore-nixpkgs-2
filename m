From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010-editor: init at 12.0.1
Date: Tue, 16 Nov 2021 19:31:12 +0000
Message-ID: <145896.rc750597477@nixpkgs.nixlore.dev>
In-Reply-To: <145896.rc750566847@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev> <145896.rc750566847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896#discussion_r750597477
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/010-editor/default.nix b/pkgs/applications/editors/010-editor/default.nix
> @@ -0,0 +1,83 @@
> +{ lib, stdenv, fetchFromGitHub, fetchurl, makeDesktopItem, autoPatchelfHook, copyDesktopItems, perlPackages, zlib, fontconfig, freetype, libxkbcommon, cups, ... }:
> +
> +let
> +  extract = fetchFromGitHub {

I don't think it has much value outside of this package.

[InstallJammer](https://en.wikipedia.org/wiki/InstallJammer) is deprecated since 2010 and I had never heard of it before. The unpacking script was in fact created to unpack another software product (NXP LPCXpresso SDK), but that was pretty much the single reference to InstallJammer unpacking on the web.

I'd say we split it off if someone has a decent use case for it (e.g. another package requiring it), other than that, I think it's a one-purpose script.
