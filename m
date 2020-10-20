From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager-sstp: init at unstable-2020-04-20, bump sstp from 1.0.12 to 1.0.13
Date: Tue, 20 Oct 2020 21:56:20 +0000
Message-ID: <100657.rc508864539@nixpkgs.nixlore.dev>
In-Reply-To: <100657.patch.72cd3086ccf9@nixpkgs.nixlore.dev>
References: <100657@nixpkgs.nixlore.dev> <100657.patch.72cd3086ccf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100657#discussion_r508864539
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/sstp/default.nix b/pkgs/tools/networking/network-manager/sstp/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchFromGitHub, substituteAll, autoreconfHook, sstp, ppp, file, intltool, pkgconfig, networkmanager, libsecret, gtk3
> +, withGnome ? true, gnome3, fetchpatch, libnma, glib }:

Wish this was split over a few lines
