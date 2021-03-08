From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: init at 0.12.0
Date: Mon, 08 Mar 2021 08:28:33 +0000
Message-ID: <109036.rc589244353@nixpkgs.nixlore.dev>
In-Reply-To: <109036.patch.46b7ee4769e8@nixpkgs.nixlore.dev>
References: <109036@nixpkgs.nixlore.dev> <109036.patch.46b7ee4769e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109036#discussion_r589244353
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron }:
> +

i'm new here, but i think you don't need to refer to `stdenv` anymore explicitly. there was a recent repo-wide commit that removed it: https://github.com/NixOS/nixpkgs/pull/115075
