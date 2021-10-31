From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cleanup
Date: Sun, 31 Oct 2021 13:25:21 +0000
Message-ID: <143990.rc739810896@nixpkgs.nixlore.dev>
In-Reply-To: <143990.rc739804489@nixpkgs.nixlore.dev>
References: <143990@nixpkgs.nixlore.dev> <143990.rc739804489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143990#discussion_r739810896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspotify/default.nix b/pkgs/development/python-modules/pyspotify/default.nix
> @@ -41,7 +41,5 @@ buildPythonPackage rec {
>      description = "A Python interface to Spotify’s online music streaming service";
>      license = licenses.unfree;
>      maintainers = with maintainers; [ lovek323 ];
> -    platforms = platforms.unix;

Because that is the default for pythonPackages and we don't repeat the default.
