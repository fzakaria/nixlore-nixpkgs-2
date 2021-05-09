From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: unstable-2021-01-25 -> 0.0.0+git20210426
Date: Sun, 09 May 2021 18:46:53 +0000
Message-ID: <122360.rc628928468@nixpkgs.nixlore.dev>
In-Reply-To: <122360.rc628919727@nixpkgs.nixlore.dev>
References: <122360@nixpkgs.nixlore.dev> <122360.rc628919727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122360#discussion_r628928468
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -1,46 +1,63 @@
> [...]
> +, dbus
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "feedbackd-unstable";
> -  version = "2021-01-25";
> +  pname = "feedbackd";
> +  version = "0.0.0+git20210426";

Ohh I see, so in this case we follow upstreams version scheme
