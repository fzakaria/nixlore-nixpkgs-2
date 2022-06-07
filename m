From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 1.1.2 -> 1.2
Date: Tue, 07 Jun 2022 22:48:05 +0000
Message-ID: <173184.rc891769001@nixpkgs.nixlore.dev>
In-Reply-To: <173184.patch.c1e680f8da4a@nixpkgs.nixlore.dev>
References: <173184@nixpkgs.nixlore.dev> <173184.patch.c1e680f8da4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173184#discussion_r891769001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -73,20 +73,6 @@ stdenv.mkDerivation rec {
>        # e.g., those from the "Effects" menu.
>        python3 = "${python3Env}/bin/python";
>      })
> -
> -    # Fix build with poppler 22.03
> -    # https://gitlab.com/inkscape/inkscape/-/merge_requests/4187
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
