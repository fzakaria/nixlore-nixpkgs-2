From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Fri, 12 Mar 2021 22:47:44 +0000
Message-ID: <116050.rc593492985@nixpkgs.nixlore.dev>
In-Reply-To: <116050.patch.93221ceffce9@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev> <116050.patch.93221ceffce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#discussion_r593492985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -30,27 +30,20 @@
> [...]
>      (substituteAll {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> -
> -    # Fix consistency error with sqlite 3.34
> -    # https://gitlab.gnome.org/GNOME/tracker/merge_requests/353
> -    (fetchpatch {

Please remove fetchpatch from inputs.
