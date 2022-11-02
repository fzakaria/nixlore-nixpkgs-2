From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: cleanup, format
Date: Wed, 02 Nov 2022 23:09:00 +0000
Message-ID: <199056.rc1012371078@nixpkgs.nixlore.dev>
In-Reply-To: <199056.rc1011402680@nixpkgs.nixlore.dev>
References: <199056@nixpkgs.nixlore.dev> <199056.rc1011402680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199056#discussion_r1012371078
X-GitHub-Login: SuperSandro2000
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

nix does not rely on version numbers to compare two packages and upgrade them so we do not need to modify them and introduce artificial ones. Regardless of the patches we apply, the upstream version is always used.
