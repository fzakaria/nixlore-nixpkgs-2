From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DelayArchitect: init at unstable-2022-01-16
Date: Sat, 05 Mar 2022 22:12:24 +0000
Message-ID: <162426.rc820153057@nixpkgs.nixlore.dev>
In-Reply-To: <162426.r901013173@nixpkgs.nixlore.dev>
References: <162426@nixpkgs.nixlore.dev> <162426.r901013173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162426#discussion_r820153057
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/DelayArchitect/default.nix b/pkgs/applications/audio/DelayArchitect/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchFromGitHub, libGL, libX11, libXext, libXrandr, libXinerama, libXcursor, freetype, alsa-lib, cmake, pkg-config, gcc-unwrapped }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "DelayArchitect";

```suggestion
  pname = "delayarchitect";
```
[Can't have uppercase letters](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming).
