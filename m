From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Rtree: fix build
Date: Sat, 13 Mar 2021 02:23:38 +0000
Message-ID: <116128.rc593544979@nixpkgs.nixlore.dev>
In-Reply-To: <116128.patch.a063e7696635@nixpkgs.nixlore.dev>
References: <116128@nixpkgs.nixlore.dev> <116128.patch.a063e7696635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116128#discussion_r593544979
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Rtree/default.nix b/pkgs/development/python-modules/Rtree/default.nix
> @@ -12,13 +12,12 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ libspatialindex ];

Only python libraries need to be propagated. This should be in `buildInputs`.
