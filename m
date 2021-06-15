From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross-compilation
Date: Tue, 15 Jun 2021 11:40:19 +0000
Message-ID: <126912.rc651705942@nixpkgs.nixlore.dev>
In-Reply-To: <126912.patch.7907718faf90@nixpkgs.nixlore.dev>
References: <126912@nixpkgs.nixlore.dev> <126912.patch.7907718faf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126912#discussion_r651705942
X-GitHub-Login: SuperSandro2000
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

Please clean those flags up like TredwellGit suggested.
