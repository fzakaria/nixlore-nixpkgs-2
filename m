From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.15 -> 0.4.17
Date: Sat, 13 Feb 2021 20:47:05 +0000
Message-ID: <113030.rc575711957@nixpkgs.nixlore.dev>
In-Reply-To: <113030.patch.e6dab819275f@nixpkgs.nixlore.dev>
References: <113030@nixpkgs.nixlore.dev> <113030.patch.e6dab819275f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113030#discussion_r575711957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -57,38 +57,6 @@ stdenv.mkDerivation rec {
>      "-DPYTHON3_SITEPKG_DIR=${placeholder "py3"}/${python3.sitePackages}"
>    ];
>  
> -  patches = [
> -    # Make build with spidermonkey_60
> -    (fetchpatch {

Please remove fetchpatch from inputs.
