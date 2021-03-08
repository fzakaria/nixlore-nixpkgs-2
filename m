From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: init at 0.12.0
Date: Mon, 08 Mar 2021 08:51:54 +0000
Message-ID: <109036.rc589257243@nixpkgs.nixlore.dev>
In-Reply-To: <109036.rc589244353@nixpkgs.nixlore.dev>
References: <109036@nixpkgs.nixlore.dev> <109036.rc589244353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109036#discussion_r589257243
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron }:
> +

It's needed here because `stdenv.mkDerivation` is called.
