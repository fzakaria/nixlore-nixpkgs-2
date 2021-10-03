From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-youtube: 3.2 -> 3.4
Date: Sun, 03 Oct 2021 14:05:34 +0000
Message-ID: <140365.rc720834155@nixpkgs.nixlore.dev>
In-Reply-To: <140365.patch.5895ece3b943@nixpkgs.nixlore.dev>
References: <140365@nixpkgs.nixlore.dev> <140365.patch.5895ece3b943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140365#discussion_r720834155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
> @@ -17,6 +17,7 @@ python3Packages.buildPythonApplication rec {
>      python3Packages.beautifulsoup4
>      python3Packages.cachetools
>      python3Packages.youtube-dl
> +    python3Packages.ytmusicapi

Please use ``  propagatedBuildInputs = with python3Packages [``.
