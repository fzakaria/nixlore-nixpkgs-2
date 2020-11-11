From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Wed, 11 Nov 2020 00:48:58 +0000
Message-ID: <103253.rc520968004@nixpkgs.nixlore.dev>
In-Reply-To: <103253.patch.7ab97fdc443c@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.patch.7ab97fdc443c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r520968004
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, cmake }:
> +stdenv.mkDerivation rec {
> +
> +  pname = "LAStools-${version}";

`version` should not be apart of `pname`.
```suggestion
  pname = "LAStools";
```
