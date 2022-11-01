From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: don't create desktop file
Date: Tue, 01 Nov 2022 00:42:24 +0000
Message-ID: <198797.rc1009979602@nixpkgs.nixlore.dev>
In-Reply-To: <198797.patch.d5769b9d915a@nixpkgs.nixlore.dev>
References: <198797@nixpkgs.nixlore.dev> <198797.patch.d5769b9d915a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198797#discussion_r1009979602
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mgba/default.nix b/pkgs/applications/emulators/mgba/default.nix
> @@ -53,19 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
>      qttools
>    ];
>  
> -  desktopItems = [

It it copied to the correct location?
