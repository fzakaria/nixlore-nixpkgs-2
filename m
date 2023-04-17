From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Mon, 17 Apr 2023 03:26:44 +0000
Message-ID: <195473.rc1168121809@nixpkgs.nixlore.dev>
In-Reply-To: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1168121809
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -22,54 +22,6 @@ let
> [...]
> -    zlib
> -  ];
> -
> -in
> -
> -stdenv.mkDerivation {
>    pname = "spotify";
>    inherit version;

Already defined on Line 16
