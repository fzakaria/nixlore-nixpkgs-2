From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Tue, 23 Feb 2021 10:17:51 +0000
Message-ID: <107836.rc580915030@nixpkgs.nixlore.dev>
In-Reply-To: <107836.rc580787485@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.rc580787485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r580915030
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-native/default.nix b/pkgs/development/libraries/mapbox-gl-native/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, qtbase, curl, libuv, glfw3 }:
> +
> +mkDerivation rec {
> +  pname = "mapbox-gl-native";
> +  version = "2020.06.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "rinigus";

I've replaced it with the upstream version (Turns out there aren't any relevant differences)
