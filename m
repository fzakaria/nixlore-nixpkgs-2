From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelnuke: init 2019-05-19
Date: Sat, 17 Apr 2021 14:23:57 +0000
Message-ID: <119709.rc615261069@nixpkgs.nixlore.dev>
In-Reply-To: <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
References: <119709@nixpkgs.nixlore.dev> <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119709#discussion_r615261069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixelnuke/default.nix b/pkgs/applications/graphics/pixelnuke/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchFromGitHub, libevent, glew, glfw, ... }:
> +
> +stdenv.mkDerivation {
> +
> +  pname = "pixelnuke";
> +
> +  version = "2019-05-19";

```suggestion
stdenv.mkDerivation {
  pname = "pixelnuke";
  version = "unstable-2019-05-19";
```
