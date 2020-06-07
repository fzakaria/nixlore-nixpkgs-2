From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: unstable-2018-04-16 -> unstable-2019-02-16
Date: Sun, 07 Jun 2020 17:10:55 +0000
Message-ID: <89732.rc436382960@nixpkgs.nixlore.dev>
In-Reply-To: <89732.patch.488c13d936ad@nixpkgs.nixlore.dev>
References: <89732@nixpkgs.nixlore.dev> <89732.patch.488c13d936ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89732#discussion_r436382960
X-GitHub-Login: oxzi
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

If I'm not mistaking, [`b14e039639ed28005fbb8bddeb5b5fa0c93475ac`][commit] was authored on 16 Feb 2019.

[commit]:https://git.suckless.org/slstatus/commit/b14e039639ed28005fbb8bddeb5b5fa0c93475ac.html
