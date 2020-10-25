From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: name -> pname
Date: Sun, 25 Oct 2020 06:04:05 +0000
Message-ID: <101582.rc511552060@nixpkgs.nixlore.dev>
In-Reply-To: <101582.rc511510948@nixpkgs.nixlore.dev>
References: <101582@nixpkgs.nixlore.dev> <101582.rc511510948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101582#discussion_r511552060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hdparm/default.nix b/pkgs/os-specific/linux/hdparm/default.nix
> @@ -1,12 +1,12 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "hdparm-9.58";
> +  pname = "hdparm";
> +  version = "9.58";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/hdparm/${name}.tar.gz";
> +    url = "mirror://sourceforge/hdparm/hdparm-${version}.tar.gz";

if this is to remain stable in the future, I think ti's fine as is
