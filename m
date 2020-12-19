From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Sat, 19 Dec 2020 07:54:22 +0000
Message-ID: <107077.rc546207794@nixpkgs.nixlore.dev>
In-Reply-To: <107077@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r546207794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPackages, cmake }:
> +rustPackages.rustPlatform.buildRustPackage rec {

```suggestion
{ stdenv, fetchFromGitHub, rustPlatform, cmake }:

rustPlatform.buildRustPackage rec {
```
