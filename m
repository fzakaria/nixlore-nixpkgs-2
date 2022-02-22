From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 22 Feb 2022 13:22:43 +0000
Message-ID: <161280.rc811939622@nixpkgs.nixlore.dev>
In-Reply-To: <161280.rc811464733@nixpkgs.nixlore.dev>
References: <161280@nixpkgs.nixlore.dev> <161280.rc811464733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161280#discussion_r811939622
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -1,21 +1,21 @@
>  { lib, stdenv, fetchurl, geant_version }:
>  
>  let
> -  mkDataset = { name, version, sha256, envvar }:
> +  mkDataset = { pname, version, sha256, envvar }:

i am unable to find one.
