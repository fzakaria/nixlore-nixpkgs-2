From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flite: add audiobackend option
Date: Sun, 23 Jul 2023 20:53:24 +0000
Message-ID: <239194.rc1271556655@nixpkgs.nixlore.dev>
In-Reply-To: <239194.patch.9a982a694624@nixpkgs.nixlore.dev>
References: <239194@nixpkgs.nixlore.dev> <239194.patch.9a982a694624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239194#discussion_r1271556655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flite/default.nix b/pkgs/development/libraries/flite/default.nix
> @@ -1,4 +1,7 @@
> -{ lib, stdenv, fetchFromGitHub, alsa-lib, fetchpatch }:
> +{ lib, stdenv, fetchFromGitHub, alsa-lib, fetchpatch, libpulseaudio, audioBackend ?
> +"pulseaudio" }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, alsa-lib
, fetchpatch
, libpulseaudio
, audioBackend ? "pulseaudio"
}:
```
