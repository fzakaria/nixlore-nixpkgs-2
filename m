From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stlink: add withGUI option
Date: Sat, 22 May 2021 13:26:44 +0000
Message-ID: <124017.rc637403979@nixpkgs.nixlore.dev>
In-Reply-To: <124017.patch.576590fbc940@nixpkgs.nixlore.dev>
References: <124017@nixpkgs.nixlore.dev> <124017.patch.576590fbc940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124017#discussion_r637403979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,4 +1,13 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, libusb1
> +, gtk3
> +, pkgconfig
> +, wrapGAppsHook
> +, withGUI ? false

Can we remove this option and enable it by default?
