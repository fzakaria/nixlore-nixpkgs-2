From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Sun, 22 Aug 2021 01:35:58 +0000
Message-ID: <132164.rc693424280@nixpkgs.nixlore.dev>
In-Reply-To: <132164.rc693271125@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev> <132164.rc693271125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164#discussion_r693424280
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -113,13 +110,13 @@ let
> [...]
> +              version = "1.6.1";
>  
>                src = fetchFromGitHub {
>                  owner = "OctoPrint";
>                  repo = "OctoPrint";
>                  rev = version;
> -                sha256 = "sha256-ZL/P/YIHynPmP8ssZZUKZDJscBsSsCq3UtOHrTVLpec=";
> +                sha256 = "0mrh7z38wyjfliq2icl4pzb196n5k7r0yxd91h7jvyajc0zmfrvw";

Not quite sure what happened here, but I updated the hash.
