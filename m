From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.system-monitor: Patch for GNOME 43 compatibility
Date: Tue, 01 Nov 2022 20:29:08 +0000
Message-ID: <198351.rc1010869575@nixpkgs.nixlore.dev>
In-Reply-To: <198351.rc1009156511@nixpkgs.nixlore.dev>
References: <198351@nixpkgs.nixlore.dev> <198351.rc1009156511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198351#discussion_r1010869575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/system-monitor/default.nix b/pkgs/desktops/gnome/extensions/system-monitor/default.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
>    ];
>  
>    patches = [
> +    # GNOME 43 compatibility
> +    (fetchpatch {
> +      url = "https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet/pull/754/commits/3b3a617f78c5e9bbce0aa2864b3989335edb37b7.patch";

They keep them long enough that fetching patches like this was not a major problem yet unless the project is completely deleted.
