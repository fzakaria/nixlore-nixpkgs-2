From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ndiswrapper: 1.62-pre -> 1.63
Date: Wed, 18 Nov 2020 08:40:49 +0000
Message-ID: <103124.rc525904698@nixpkgs.nixlore.dev>
In-Reply-To: <103124.rc525432808@nixpkgs.nixlore.dev>
References: <103124@nixpkgs.nixlore.dev> <103124.rc525432808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103124#discussion_r525904698
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ndiswrapper/default.nix b/pkgs/os-specific/linux/ndiswrapper/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, kernel, perl, kmod, libelf }:
>  let
> -  version = "1.62-pre";
> +  version = "1.63";

I didn't realize that the GH version is a mirror. Is there any reason we aren't using the upstream version in the first place?
