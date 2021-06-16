From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross-compilation
Date: Wed, 16 Jun 2021 17:01:50 +0000
Message-ID: <126912.rc652880322@nixpkgs.nixlore.dev>
In-Reply-To: <126912.rc651705942@nixpkgs.nixlore.dev>
References: <126912@nixpkgs.nixlore.dev> <126912.rc651705942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126912#discussion_r652880322
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
> @@ -136,7 +144,7 @@ stdenv.mkDerivation rec {
>      #"--prefix="
>      #"--libc="
>      #"--libdir="
> -    "--enable-external-build"
> +    #"--enable-external-build"

Done
