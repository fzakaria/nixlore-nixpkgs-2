From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.3rc4 -> 9.3
Date: Tue, 11 May 2021 15:25:28 +0000
Message-ID: <122592.rc630281168@nixpkgs.nixlore.dev>
In-Reply-To: <122592.patch.2a95fe1aea19@nixpkgs.nixlore.dev>
References: <122592@nixpkgs.nixlore.dev> <122592.patch.2a95fe1aea19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122592#discussion_r630281168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -84,23 +84,6 @@ stdenv.mkDerivation rec {
>      makeWrapper
>    ];
>  
> -  patches = [
> -    # Fix for locale specific tests causing issues. Already upstream.
> -    # Backport of https://github.com/gap-system/gap/pull/4022
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
