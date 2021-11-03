From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plasma5: 5.23.1 -> 5.23.2
Date: Wed, 03 Nov 2021 12:48:49 +0000
Message-ID: <144124.rc741902610@nixpkgs.nixlore.dev>
In-Reply-To: <144124.patch.615aa79f5ee4@nixpkgs.nixlore.dev>
References: <144124@nixpkgs.nixlore.dev> <144124.patch.615aa79f5ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144124#discussion_r741902610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -53,12 +53,6 @@ mkDerivation {
>      ./0001-startkde.patch
>      ./0002-absolute-wallpaper-install-dir.patch
>      ./0003-startkde-unit-detection.patch
> -    # Included in 5.23.2
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
