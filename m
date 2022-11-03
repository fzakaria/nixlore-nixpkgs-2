From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: cleanup, format
Date: Thu, 03 Nov 2022 21:42:16 +0000
Message-ID: <199056.rc1013422366@nixpkgs.nixlore.dev>
In-Reply-To: <199056.rc1011402680@nixpkgs.nixlore.dev>
References: <199056@nixpkgs.nixlore.dev> <199056.rc1011402680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199056#discussion_r1013422366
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

Thanks for clarifying. I was not able to find versioning guidance in the Nix docs (perhaps wasn't looking hard enough).
