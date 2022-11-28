From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desmume: unbreak on aarch64-linux
Date: Mon, 28 Nov 2022 22:58:32 +0000
Message-ID: <203377.rc1034135745@nixpkgs.nixlore.dev>
In-Reply-To: <203377.patch.255cfa731a7d@nixpkgs.nixlore.dev>
References: <203377@nixpkgs.nixlore.dev> <203377.patch.255cfa731a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203377#discussion_r1034135745
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/desmume/default.nix b/pkgs/applications/emulators/desmume/default.nix
> @@ -81,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.gpl2Plus;
>      maintainers = [ maintainers.AndersonTorres ];
>      platforms = platforms.unix;
> -    broken = stdenv.isAarch64 && stdenv.isLinux; # ofborg failed

So this fulfills the TODOs!
