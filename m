From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroidrpg: remove build-time flags embedding into binary
Date: Mon, 19 Sep 2022 12:20:02 +0000
Message-ID: <191810.rc974183205@nixpkgs.nixlore.dev>
In-Reply-To: <191810.rc974159462@nixpkgs.nixlore.dev>
References: <191810@nixpkgs.nixlore.dev> <191810.rc974159462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191810#discussion_r974183205
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroidrpg/default.nix b/pkgs/games/freedroidrpg/default.nix
> @@ -18,6 +18,8 @@ in stdenv.mkDerivation {
>        url = "https://gitlab.com/freedroid/freedroid-src/-/commit/e610d427374226b79da5258d979936459f30c761.patch";
>        sha256 = "1s7sw4dkc7b6i72j6x47driq6v0k3wss48l9ivd4fw40n3iaxjb1";
>      })
> +
> +    ./drop-build-deps.patch

Sounds good! Added comment you suggested as is.
