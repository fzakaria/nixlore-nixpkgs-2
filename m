From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnethack: 5.2.0 -> 5.3.2
Date: Sun, 13 Sep 2020 21:08:06 +0000
Message-ID: <97595.rc487577601@nixpkgs.nixlore.dev>
In-Reply-To: <97595.rc487480815@nixpkgs.nixlore.dev>
References: <97595@nixpkgs.nixlore.dev> <97595.rc487480815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97595#discussion_r487577601
X-GitHub-Login: Mathnerd314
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

Then there should be a comment in the manual on that. But there isn't: https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.xml#L862
