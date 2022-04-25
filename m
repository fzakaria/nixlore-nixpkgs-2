From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.flask-testing: disable failing tests
Date: Mon, 25 Apr 2022 22:36:23 +0000
Message-ID: <170243.rc858078342@nixpkgs.nixlore.dev>
In-Reply-To: <170243.patch.559911675394@nixpkgs.nixlore.dev>
References: <170243@nixpkgs.nixlore.dev> <170243.patch.559911675394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170243#discussion_r858078342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
> @@ -1,38 +1,63 @@
> [...]
>  
>    meta = with lib; {
> -    homepage = "https://github.com/SwagLyrics/SwSpotify";
>      description = "Library to get the currently playing song and artist from Spotify";
> +    homepage = "https://github.com/SwagLyrics/SwSpotify";
>      license = licenses.mit;
>      maintainers = with maintainers; [ siraben ];
>      platforms = platforms.unix;

```suggestion
```
