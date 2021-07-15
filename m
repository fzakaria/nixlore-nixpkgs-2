From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: 2021.703.0 -> 2021.707.0
Date: Thu, 15 Jul 2021 21:07:01 +0000
Message-ID: <130283.rc670805671@nixpkgs.nixlore.dev>
In-Reply-To: <130283.rc670715647@nixpkgs.nixlore.dev>
References: <130283@nixpkgs.nixlore.dev> <130283.rc670715647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130283#discussion_r670805671
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -16,13 +16,13 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "osu-lazer";
> -  version = "2021.703.0";
> +  version = "2021.707.0-lazer";

Yeah, I was confused by that too. Since they're same commit, I think we should do that.
