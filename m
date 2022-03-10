From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladeRF: 2.2.1 -> 2.4.1
Date: Thu, 10 Mar 2022 20:41:17 +0000
Message-ID: <163337.rc824138145@nixpkgs.nixlore.dev>
In-Reply-To: <163337.rc821888054@nixpkgs.nixlore.dev>
References: <163337@nixpkgs.nixlore.dev> <163337.rc821888054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163337#discussion_r824138145
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
> @@ -10,24 +10,15 @@ let
>    };
>  in stdenv.mkDerivation rec {
>    pname = "libbladeRF";
> -  version = "2.2.1";
> +  version = "2.4.1";

It still works for me, so I decided not to touch it. The commit in nixpkgs right now refers to a 2017 release, while the latest release is from 2019. I suppose I could bump it as well, but that would require more testing that I might not be able to provide.
