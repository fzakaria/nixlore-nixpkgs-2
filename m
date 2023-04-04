From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.22.16 -> 3.28.5
Date: Tue, 04 Apr 2023 18:45:08 +0000
Message-ID: <224648.rc1157636414@nixpkgs.nixlore.dev>
In-Reply-To: <224648.rc1157594710@nixpkgs.nixlore.dev>
References: <224648@nixpkgs.nixlore.dev> <224648.rc1157594710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224648#discussion_r1157636414
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
> @@ -18,6 +18,7 @@ in symlinkJoin rec {
>    pythonInputs = qgis-ltr-unwrapped.pythonBuildInputs ++ (extraPythonPackages qgis-ltr-unwrapped.py.pkgs);
>  
>    postBuild = ''
> +    # unpackPhase

Just to sync `ltr.nix` with `default.nix`. This was the only difference except version and hash between those files.
