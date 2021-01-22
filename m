From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 07:23:31 +0000
Message-ID: <110442.rc562433525@nixpkgs.nixlore.dev>
In-Reply-To: <110442.patch.e19569f6a7cf@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev> <110442.patch.e19569f6a7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#discussion_r562433525
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dsf2flac/default.nix b/pkgs/applications/audio/dsf2flac/default.nix
> @@ -2,8 +2,8 @@
>  , taglib, zlib }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "dsf2flac";
> -  version = "unstable-2018-01-02";
> +  pname = "dsf2flac-unstable";

this will break the build, as pname is used to determine the src
