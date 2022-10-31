From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.system-monitor: Patch for GNOME 43 compatibility
Date: Mon, 31 Oct 2022 13:51:39 +0000
Message-ID: <198351.rc1009443935@nixpkgs.nixlore.dev>
In-Reply-To: <198351.rc1009156511@nixpkgs.nixlore.dev>
References: <198351@nixpkgs.nixlore.dev> <198351.rc1009156511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198351#discussion_r1009443935
X-GitHub-Login: andersk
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

I don’t see any reason to think it would. https://github.com/NixOS/nixpkgs/pull/1/commits/d0d4123962ed53266319dff6b19c42444b26bb7a.patch still works.
