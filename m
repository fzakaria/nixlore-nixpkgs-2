From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: cleanup, format
Date: Wed, 02 Nov 2022 09:03:44 +0000
Message-ID: <199056.rc1011402680@nixpkgs.nixlore.dev>
In-Reply-To: <199056.patch.5814c516f3f0@nixpkgs.nixlore.dev>
References: <199056@nixpkgs.nixlore.dev> <199056.patch.5814c516f3f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199056#discussion_r1011402680
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -4,12 +4,10 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "netatalk";
> -  release = "3.1.13";
> -  patch = "3";
> -  version = "${release}_${patch}";
> +  version = "3.1.13";

What's the idea behind going from `3.1.13_3` to `3.1.13`? 3.1.13 is the upstream release and the package is patched quite a bit.
