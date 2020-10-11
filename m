From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] A bunch of updates
Date: Sun, 11 Oct 2020 18:06:29 +0000
Message-ID: <100193.rc502947237@nixpkgs.nixlore.dev>
In-Reply-To: <100193.patch.781753db45c0@nixpkgs.nixlore.dev>
References: <100193@nixpkgs.nixlore.dev> <100193.patch.781753db45c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100193#discussion_r502947237
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pari/default.nix b/pkgs/applications/science/math/pari/default.nix
> @@ -82,7 +72,6 @@ stdenv.mkDerivation rec {
>             of the GP language.
>      '';
>      homepage    = "http://pari.math.u-bordeaux.fr";
> -    downloadPage = "http://pari.math.u-bordeaux.fr/download.html";

Why? I think homepage doesn't have direct tarball link, and the download page does…
