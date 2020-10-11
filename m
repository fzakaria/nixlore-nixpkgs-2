From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] A bunch of updates
Date: Sun, 11 Oct 2020 20:19:31 +0000
Message-ID: <100193.rc502961201@nixpkgs.nixlore.dev>
In-Reply-To: <100193.rc502947237@nixpkgs.nixlore.dev>
References: <100193@nixpkgs.nixlore.dev> <100193.rc502947237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100193#discussion_r502961201
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pari/default.nix b/pkgs/applications/science/math/pari/default.nix
> @@ -82,7 +72,6 @@ stdenv.mkDerivation rec {
>             of the GP language.
>      '';
>      homepage    = "http://pari.math.u-bordeaux.fr";
> -    downloadPage = "http://pari.math.u-bordeaux.fr/download.html";

Well, I think it is a bit superfluous, and we don't use "updaters" here. But yes, on the other hand the direct link is not so obvious.
