From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: Remove
Date: Thu, 16 Jun 2022 21:23:13 +0000
Message-ID: <177925.rc899533009@nixpkgs.nixlore.dev>
In-Reply-To: <177925.rc899526061@nixpkgs.nixlore.dev>
References: <177925@nixpkgs.nixlore.dev> <177925.rc899526061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177925#discussion_r899533009
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -527,6 +527,7 @@ mapAliases ({
>    google-gflags = gflags; # Added 2019-07-25
>    google-musicmanager = throw "google-musicmanager has been removed because Google Play Music was discontinued"; # Added 2021-03-07
>    google-music-scripts = throw "google-music-scripts has been removed because Google Play Music was discontinued"; # Added 2021-03-07
> +  google-play-music-desktop-player = throw "GPMDP shows a black screen, upstream homepage is dead, use 'ytmdesktop' instead"; # Added 2022-06-16

Missed the file during commit, thanks.
