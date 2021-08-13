From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openblas: 0.3.15 -> 0.3.17
Date: Fri, 13 Aug 2021 10:57:38 +0000
Message-ID: <133694.rc688427024@nixpkgs.nixlore.dev>
In-Reply-To: <133694.patch.6bc10e34bdd1@nixpkgs.nixlore.dev>
References: <133694@nixpkgs.nixlore.dev> <133694.patch.6bc10e34bdd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133694#discussion_r688427024
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -140,20 +140,6 @@ stdenv.mkDerivation rec {
>      sha256 = "1qjr02cqncv20abdp1yzr55n7smhx6h9chqvb0xbp18byynvj87w";

You need to update the `sha256`, or it will just build the old version.
