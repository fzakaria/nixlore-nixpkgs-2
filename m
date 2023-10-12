From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed-vr: init at 9.6
Date: Thu, 12 Oct 2023 01:35:36 +0000
Message-ID: <260362.rc1355944238@nixpkgs.nixlore.dev>
In-Reply-To: <260362.rc1354241839@nixpkgs.nixlore.dev>
References: <260362@nixpkgs.nixlore.dev> <260362.rc1354241839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260362#discussion_r1355944238
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/immersed-vr/default.nix b/pkgs/applications/misc/immersed-vr/default.nix
> @@ -0,0 +1,23 @@
> +{pkgs ? import <nixpkgs> {}, fetchurl, lib }:
> +pkgs.appimageTools.wrapType2 {
> +  pname = "immersed-vr";
> +  version = "9.6";
> +
> +  src = fetchurl {
> +    url = "https://static.immersed.com/dl/Immersed-x86_64.AppImage";

where are the examples? I cannot find that...
