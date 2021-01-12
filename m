From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] openjpeg 2.3.1 -> 2.4.0
Date: Tue, 12 Jan 2021 10:48:17 +0000
Message-ID: <109085.rc555679133@nixpkgs.nixlore.dev>
In-Reply-To: <109085.rc555585408@nixpkgs.nixlore.dev>
References: <109085@nixpkgs.nixlore.dev> <109085.rc555585408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109085#discussion_r555679133
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openjpeg/2.x.nix b/pkgs/development/libraries/openjpeg/2.x.nix
> @@ -14,8 +14,12 @@ callPackage ./generic.nix (args // rec {
>    patches = [
>      ./fix-cmake-config-includedir.patch
>      (fetchpatch {

Thanks, reflected that in the comment.
