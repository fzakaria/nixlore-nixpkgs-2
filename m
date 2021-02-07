From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webrtc-audio-processing: 0.3.1 -> 1.0
Date: Sun, 07 Feb 2021 16:07:49 +0000
Message-ID: <112293.rc571639833@nixpkgs.nixlore.dev>
In-Reply-To: <112293.patch.5c5a9907132e@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev> <112293.patch.5c5a9907132e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293#discussion_r571639833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -1,14 +1,17 @@
> -{ lib, stdenv, fetchurl, darwin }:
> +{ lib, stdenv, fetchurl, darwin, meson, abseil-cpp, ninja }:
>  
>  stdenv.mkDerivation rec {
> -  name = "webrtc-audio-processing-0.3.1";
> +  name = "webrtc-audio-processing-1.0";

```suggestion
  pname = "webrtc-audio-processing";
  version = "1.0";
```
