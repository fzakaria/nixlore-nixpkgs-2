From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:24:31 +0000
Message-ID: <126894.rc651380517@nixpkgs.nixlore.dev>
In-Reply-To: <126894@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651380517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gbsplay/default.nix b/pkgs/applications/audio/gbsplay/default.nix
> @@ -1,11 +1,12 @@
>  { lib, stdenv, fetchFromGitHub, libpulseaudio }:
>  
> -stdenv.mkDerivation {
> -  name = "gbsplay-2016-12-17";
> +stdenv.mkDerivation rec {
> +  pname = "gbsplay";
> +  version = "2016-12-17";

```suggestion
  version = "unstable-2016-12-17";
```
