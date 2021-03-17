From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Wed, 17 Mar 2021 21:18:08 +0000
Message-ID: <116645.rc596389501@nixpkgs.nixlore.dev>
In-Reply-To: <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r596389501
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, boost169, rapidjson, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vowpal-wabbit";
> +  version = "8.9.2";
> +
> +  src =
> +    fetchFromGitHub {

This is mainly subjective, however for consistency with other derivations in nixpkgs this would be prefferable as well.
```suggestion
  src = fetchFromGithub {
```
