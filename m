From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added Orchis-Theme and Reversal-Icon-Theme
Date: Mon, 02 Nov 2020 01:36:30 +0000
Message-ID: <102406.rc515703499@nixpkgs.nixlore.dev>
In-Reply-To: <102406.patch.0c7930e1b0d9@nixpkgs.nixlore.dev>
References: <102406@nixpkgs.nixlore.dev> <102406.patch.0c7930e1b0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102406#discussion_r515703499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchFromGitHub, gtk3, gnome-themes-extra, gtk-engine-murrine, bc }:
> +stdenv.mkDerivation rec {
> +  pname = "orchis-theme";
> +  version = "unstable";

Missing date. It should look like ``unstable-YEAR-MONTH-DATE``.
