From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_gui: migrate to wxGTK32
Date: Sat, 08 Oct 2022 11:30:02 +0000
Message-ID: <195007.rc990630204@nixpkgs.nixlore.dev>
In-Reply-To: <195007.patch.8f31bb2012e6@nixpkgs.nixlore.dev>
References: <195007@nixpkgs.nixlore.dev> <195007.patch.8f31bb2012e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195007#discussion_r990630204
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/spatialite-gui/default.nix b/pkgs/applications/gis/spatialite-gui/default.nix
> @@ -56,9 +55,9 @@ stdenv.mkDerivation rec {
>      proj
>      sqlite
>      virtualpg
> +    wxGTK32

```suggestion
    wxGTK
```
