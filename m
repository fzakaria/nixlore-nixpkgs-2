From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Populate meta.pkgConfigModules for more packages
Date: Tue, 08 Aug 2023 13:55:30 +0000
Message-ID: <247939.rc1287162912@nixpkgs.nixlore.dev>
In-Reply-To: <247939.rc1287138822@nixpkgs.nixlore.dev>
References: <247939@nixpkgs.nixlore.dev> <247939.rc1287138822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247939#discussion_r1287162912
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatrie/default.nix b/pkgs/development/libraries/libdatrie/default.nix
> @@ -42,5 +42,6 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ ];
> +    pkgConfigModules = [ "datrie-2.0" ];

Its actually not the first time I noticed that. For libxcb I accidentally put "xcb.pc" in the pkgConfigModules list and it still fixed my dependency.
