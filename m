From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added Orchis-Theme and Reversal-Icon-Theme
Date: Mon, 02 Nov 2020 01:35:11 +0000
Message-ID: <102406.rc515703310@nixpkgs.nixlore.dev>
In-Reply-To: <102406.patch.db034688d24b@nixpkgs.nixlore.dev>
References: <102406@nixpkgs.nixlore.dev> <102406.patch.db034688d24b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102406#discussion_r515703310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/reversal-icon-theme/default.nix b/pkgs/data/icons/reversal-icon-theme/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub, gtk3, gnome-themes-extra, gtk-engine-murrine, bc }:
> +stdenv.mkDerivation rec {
> +  pname = "reversal-icon-theme";
> +  version = "unstable";

Missing date. It should look like ``unstable-YEAR-MONTH-DATE``.
