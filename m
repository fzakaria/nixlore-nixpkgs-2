From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cleanup
Date: Sun, 31 Oct 2021 12:34:48 +0000
Message-ID: <143990.rc739804489@nixpkgs.nixlore.dev>
In-Reply-To: <143990.patch.c1a746083b6d@nixpkgs.nixlore.dev>
References: <143990@nixpkgs.nixlore.dev> <143990.patch.c1a746083b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143990#discussion_r739804489
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspotify/default.nix b/pkgs/development/python-modules/pyspotify/default.nix
> @@ -41,7 +41,5 @@ buildPythonPackage rec {
>      description = "A Python interface to Spotify’s online music streaming service";
>      license = licenses.unfree;
>      maintainers = with maintainers; [ lovek323 ];
> -    platforms = platforms.unix;

why did that line go away completely?
