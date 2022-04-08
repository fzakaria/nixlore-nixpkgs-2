From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2022.3.8.2 -> 2022.4.8
Date: Fri, 08 Apr 2022 11:02:36 +0000
Message-ID: <167845.rc845999005@nixpkgs.nixlore.dev>
In-Reply-To: <167845.patch.2fffc119081c@nixpkgs.nixlore.dev>
References: <167845@nixpkgs.nixlore.dev> <167845.patch.2fffc119081c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167845#discussion_r845999005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -20,15 +21,15 @@ buildPythonPackage rec {
> [...]
>      inherit pname;
>      version = builtins.replaceStrings [ ".0" ] [ "." ] version;
> -    sha256 = "sha256-aFRleMGObOh0ULU3adXVt/WiPlIJeEl222x8y/eVSyE=";
> +    sha256 = "sha256-h1jQFlCdRXS5D73pdapwra73HtXnoZUUFYj21pRSBbo=";
>    };
>  
> -  propagatedBuildInputs = [ brotli mutagen pycryptodomex websockets ];
> +  propagatedBuildInputs = [ brotli certifi mutagen pycryptodomex websockets ];

We don't need certifi because our certificates are either up to date already or certifi is also out of date

`https://github.com/yt-dlp/yt-dlp/pull/3115/files`
