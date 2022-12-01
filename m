From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Thu, 01 Dec 2022 22:13:17 +0000
Message-ID: <201917.rc1037608677@nixpkgs.nixlore.dev>
In-Reply-To: <201917.rc1033036998@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.rc1033036998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1037608677
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/update-lib.sh b/pkgs/applications/emulators/wine/update-lib.sh
> @@ -0,0 +1,50 @@
> +sources_file=pkgs/applications/emulators/wine/sources.nix

Went with `__curPos`; LMK if something else is desired.
