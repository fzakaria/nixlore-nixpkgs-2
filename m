From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 28 Jun 2023 17:22:28 +0000
Message-ID: <231951.rc1245541021@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1245541021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/stub.nix b/pkgs/tools/system/lanzaboote/stub.nix
> @@ -0,0 +1,32 @@
> +{ rustPlatform, stdenv, lib, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage
> +rec {
> +  pname = "lanzaboote_stub";
> +  version = "0.3.0";
> +  src = fetchFromGitHub {

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "lanzaboote_stub";
  version = "0.3.0";

  src = fetchFromGitHub {
```
