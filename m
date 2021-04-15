From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Thu, 15 Apr 2021 16:36:02 +0000
Message-ID: <119367.rc614223939@nixpkgs.nixlore.dev>
In-Reply-To: <119367.patch.423aa966e866@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev> <119367.patch.423aa966e866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#discussion_r614223939
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -63,6 +63,9 @@ let
>      zlib
>    ];
>  
> +  callPackage = newScope spotify;
> +  spotify-adblock = callPackage ./spotify-adblock.nix {};
> +

broken. `spotify` is not defined here
