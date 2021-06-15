From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross-compilation
Date: Tue, 15 Jun 2021 11:39:26 +0000
Message-ID: <126912.rc651705302@nixpkgs.nixlore.dev>
In-Reply-To: <126912.patch.7907718faf90@nixpkgs.nixlore.dev>
References: <126912@nixpkgs.nixlore.dev> <126912.patch.7907718faf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126912#discussion_r651705302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
> @@ -65,7 +65,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-EZP33U10fchyqy7Jr26vHgUUfWR6xtG3fcMWUII0m9w=";
>    };
>  
> -  postPatch = "patchShebangs .";
> +  postPatch = ''
> +    patchShebangs .

Please be more specific which files need to be patched.
