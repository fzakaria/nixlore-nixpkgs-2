From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3hires: init at 2020-05-07
Date: Thu, 14 Jan 2021 19:26:48 +0000
Message-ID: <109315.rc557640746@nixpkgs.nixlore.dev>
In-Reply-To: <109315.rc557077138@nixpkgs.nixlore.dev>
References: <109315@nixpkgs.nixlore.dev> <109315.rc557077138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109315#discussion_r557640746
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

I still have the unpacked contents though, just not sure how to recreate the original archive, I don't think it's deterministic, so hash would change
