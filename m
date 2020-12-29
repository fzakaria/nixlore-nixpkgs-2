From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metamath: 0.193 -> 0.194
Date: Tue, 29 Dec 2020 07:29:02 +0000
Message-ID: <107785.rc549598882@nixpkgs.nixlore.dev>
In-Reply-To: <107785.rc549558291@nixpkgs.nixlore.dev>
References: <107785@nixpkgs.nixlore.dev> <107785.rc549558291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107785#discussion_r549598882
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
> @@ -1,16 +1,18 @@
>  { stdenv, fetchFromGitHub, autoreconfHook }:
>  
> -stdenv.mkDerivation {
> +let
> +  version = "0.194";
> +in stdenv.mkDerivation {

I'm not a huge fan of using `rec` for just a single entry, it feels very overkill to me
