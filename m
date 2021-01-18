From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3hires: init at 2020-05-07
Date: Mon, 18 Jan 2021 16:15:00 +0000
Message-ID: <109315.rc559673947@nixpkgs.nixlore.dev>
In-Reply-To: <109315.rc557077138@nixpkgs.nixlore.dev>
References: <109315@nixpkgs.nixlore.dev> <109315.rc557077138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109315#discussion_r559673947
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/content/hires.nix b/pkgs/games/quake3/content/hires.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchzip }:
> +
> +stdenv.mkDerivation {
> +  pname = "quake3hires";
> +  version = "2020-05-07"; # Unknown version, used the date of adding the package.
> +
> +  src = fetchzip {
> +    url = https://ioquake3.org/files/xcsv_hires.zip;

Ah, I see, sorry, never used it before.
It seems that there actually is a capture from 2020 available, I updated the PR.
Note, that the most recent capture contains a corrupted archive - the contents under URL used match the hash I have locally though
