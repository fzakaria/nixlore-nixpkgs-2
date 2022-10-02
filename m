From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xinetd: 2.3.15 -> 2.3.15.4, switch to openSUSE fork
Date: Sun, 02 Oct 2022 17:58:52 +0000
Message-ID: <190323.rc985274375@nixpkgs.nixlore.dev>
In-Reply-To: <190323.rc985268590@nixpkgs.nixlore.dev>
References: <190323@nixpkgs.nixlore.dev> <190323.rc985268590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190323#discussion_r985274375
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xinetd/default.nix b/pkgs/servers/xinetd/default.nix
> @@ -1,31 +1,32 @@
> [...]
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "xinetd";
> -  version = "2.3.15";
> +  version = "2.3.15.4";
>  
>    src = fetchurl {

Not the same thing
