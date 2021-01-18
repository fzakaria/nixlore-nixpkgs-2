From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.6.0-git
Date: Mon, 18 Jan 2021 19:14:22 +0000
Message-ID: <106576.rc559756772@nixpkgs.nixlore.dev>
In-Reply-To: <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
References: <106576@nixpkgs.nixlore.dev> <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106576#discussion_r559756772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, gcc10Stdenv, cmake, pkgconfig, nlohmann_json, capstone, file, glfw3, glm, jsoncpp, llvm_9, openssl, python38, fetchFromGitHub }:
> +gcc10Stdenv.mkDerivation rec {

```suggestion
{ stdenv, cmake, pkg-config, nlohmann_json, capstone, file, glfw3, glm, jsoncpp, llvm_9, openssl, python3, fetchFromGitHub }:

stdenv.mkDerivation rec {
```
