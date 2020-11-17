From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ndiswrapper: 1.62-pre -> 1.63
Date: Tue, 17 Nov 2020 21:53:27 +0000
Message-ID: <103124.rc525549508@nixpkgs.nixlore.dev>
In-Reply-To: <103124.rc525432808@nixpkgs.nixlore.dev>
References: <103124@nixpkgs.nixlore.dev> <103124.rc525432808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103124#discussion_r525549508
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ndiswrapper/default.nix b/pkgs/os-specific/linux/ndiswrapper/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, kernel, perl, kmod, libelf }:
>  let
> -  version = "1.62-pre";
> +  version = "1.63";

I've checked that the code matches https://sourceforge.net/projects/ndiswrapper/files/stable/ v1.63 -- but really it would probably be better to switch the upstream to sf.net instead of github if the git repo maintainer isn't using tags consistently.
