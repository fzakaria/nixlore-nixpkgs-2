From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_gui: migrate to wxGTK32
Date: Sat, 08 Oct 2022 14:11:09 +0000
Message-ID: <195007.rc990646821@nixpkgs.nixlore.dev>
In-Reply-To: <195007.rc990630204@nixpkgs.nixlore.dev>
References: <195007@nixpkgs.nixlore.dev> <195007.rc990630204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195007#discussion_r990646821
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/spatialite-gui/default.nix b/pkgs/applications/gis/spatialite-gui/default.nix
> @@ -56,9 +55,9 @@ stdenv.mkDerivation rec {
>      proj
>      sqlite
>      virtualpg
> +    wxGTK32

Done. Thanks!
