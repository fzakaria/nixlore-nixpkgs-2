From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma5: 5.22.5 -> 5.23.0
Date: Fri, 15 Oct 2021 12:44:11 +0000
Message-ID: <141670.rc729783719@nixpkgs.nixlore.dev>
In-Reply-To: <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
References: <141670@nixpkgs.nixlore.dev> <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141670#discussion_r729783719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -40,18 +40,6 @@ mkDerivation {
>      ./0002-xwayland.patch
>      ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
>      ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
> -    # Fix build against libglvnd 1.3.4+
> -    # Remove with release 5.22.90
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
