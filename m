From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: unstable-2018-04-16 -> unstable-2019-02-16
Date: Sun, 07 Jun 2020 17:49:28 +0000
Message-ID: <89732.rc436386309@nixpkgs.nixlore.dev>
In-Reply-To: <89732.rc436382960@nixpkgs.nixlore.dev>
References: <89732@nixpkgs.nixlore.dev> <89732.rc436382960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89732#discussion_r436386309
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +{ stdenv, fetchgit, pkgconfig, writeText, libX11, conf ? null, patches ? [] }:
>  
>  with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
>    pname = "slstatus";
> -  version = "unstable-2018-04-16";
> +  version = "unstable-2019-02-17";

That's odd, `nix-prefetch-git` told me it's from the 17th. Looks like you're right though, I'll change it to the 16th :+1:
