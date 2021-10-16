From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Sat, 16 Oct 2021 18:19:05 +0000
Message-ID: <139657.rc730295870@nixpkgs.nixlore.dev>
In-Reply-To: <139657.patch.1b1dcd94e57b@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev> <139657.patch.1b1dcd94e57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#discussion_r730295870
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
