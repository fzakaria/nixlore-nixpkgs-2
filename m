From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnethack: 5.2.0 -> 5.3.2
Date: Tue, 15 Sep 2020 03:48:04 +0000
Message-ID: <97595.rc488365669@nixpkgs.nixlore.dev>
In-Reply-To: <97595.rc487480815@nixpkgs.nixlore.dev>
References: <97595@nixpkgs.nixlore.dev> <97595.rc487480815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97595#discussion_r488365669
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unnethack/default.nix b/pkgs/games/unnethack/default.nix
> @@ -22,6 +24,13 @@ stdenv.mkDerivation rec {
>                     ];
>  
>    makeFlags = [ "GAMEPERM=744" ];
> +  patches = [
> +    (fetchpatch {

In the case of the manual, the name of the patch gives away the intent. although we should probably add that maintainer-ship is a lot easier when the patches mention whether they should be removed when bumping.
