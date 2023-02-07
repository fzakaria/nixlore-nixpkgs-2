From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 17:25:12 +0000
Message-ID: <215056.rc1098978821@nixpkgs.nixlore.dev>
In-Reply-To: <215056.rc1098163922@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.rc1098163922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098978821
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/6.x.nix b/pkgs/applications/graphics/ImageMagick/6.x.nix
> @@ -33,7 +34,7 @@ let
>      else null;
>  in
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: with finalAttrs; {

didn't review the rest of the files but this change lgtm
