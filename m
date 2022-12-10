From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayidle: 1.7.1 -> 1.8.0
Date: Sat, 10 Dec 2022 19:27:12 +0000
Message-ID: <204890.rc1045127868@nixpkgs.nixlore.dev>
In-Reply-To: <204890.patch.89802ab16095@nixpkgs.nixlore.dev>
References: <204890@nixpkgs.nixlore.dev> <204890.patch.89802ab16095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204890#discussion_r1045127868
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/idle.nix b/pkgs/applications/window-managers/sway/idle.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [ "-Dman-pages=enabled" "-Dlogind=${if systemdSupport then "enabled" else "disabled"}" ];
>  
> -  # Remove the `%zu` patch for the next release after 1.7.1.
> +  # Remove the `%zu` patch for the next release after 1.8.0.
>    # https://github.com/swaywm/swayidle/commit/e81d40fca7533f73319e76e42fa9694b21cc9e6e

This substitution should be dropped completely as the linked commit is in this release. (Sorry, GitHub won't let me suggest deleting the lines outside the diff)
