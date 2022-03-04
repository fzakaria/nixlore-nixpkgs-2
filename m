From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Fri, 04 Mar 2022 22:48:59 +0000
Message-ID: <161997.rc819968225@nixpkgs.nixlore.dev>
In-Reply-To: <161997.patch.c4aaa4ce1c6d@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev> <161997.patch.c4aaa4ce1c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#discussion_r819968225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -51,7 +50,6 @@ let
>    # Zachtronics and a few other studios expect STEAM_LD_LIBRARY_PATH to be present
>    exportLDPath = ''
>      export LD_LIBRARY_PATH=${lib.concatStringsSep ":" ldPath}''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
> -    export STEAM_LD_LIBRARY_PATH="$STEAM_LD_LIBRARY_PATH''${STEAM_LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"

Interesting, I'm fine with reverting this change
