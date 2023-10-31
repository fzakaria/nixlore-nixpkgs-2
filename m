From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Tue, 31 Oct 2023 10:57:21 +0000
Message-ID: <242359.rc1377406615@nixpkgs.nixlore.dev>
In-Reply-To: <242359.patch.54439670f5e4@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev> <242359.patch.54439670f5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#discussion_r1377406615
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -465,7 +465,6 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withDrm "libdrm")
>      (enableFeature withIconv "iconv")
>      (enableFeature withJack "libjack")
> -    (enableFeature withMfx "libmfx")

Why?
