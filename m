From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 28 Dec 2020 22:05:20 +0000
Message-ID: <107836.rc549501166@nixpkgs.nixlore.dev>
In-Reply-To: <107836.patch.e9fe70c13ed5@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.patch.e9fe70c13ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549501166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-native/default.nix b/pkgs/development/libraries/mapbox-gl-native/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, mkDerivation, fetchFromGitHub, cmake, pkgconfig,
> +qtbase, curl, libuv, glfw3 }:
> +
> +mkDerivation rec {
> +  pname = "mapbox-gl-native";
> +  version = "2020.06.07";
> +  src = fetchFromGitHub {

```suggestion
mkDerivation rec {
  pname = "mapbox-gl-native";
  version = "2020.06.07";

  src = fetchFromGitHub {
```
