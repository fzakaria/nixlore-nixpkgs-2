From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: remove wine dependency
Date: Sat, 06 Nov 2021 20:35:07 +0000
Message-ID: <144881.rc744165880@nixpkgs.nixlore.dev>
In-Reply-To: <144881.patch.68ca39a775a6@nixpkgs.nixlore.dev>
References: <144881@nixpkgs.nixlore.dev> <144881.patch.68ca39a775a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144881#discussion_r744165880
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/winetricks.nix b/pkgs/misc/emulators/wine/winetricks.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    # coreutils is for sha1sum
>    pathAdd = lib.concatMapStringsSep ":" (x: x + "/bin")
>      (lib.filter (x: x != null)

I added the filter so I could remove the wine dependency in protontricks, it probably isn't necessary anymore with this change.
