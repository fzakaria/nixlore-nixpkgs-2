From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:24:41 +0000
Message-ID: <126894.rc651380575@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651380575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dirt/default.nix b/pkgs/applications/audio/dirt/default.nix
> @@ -1,7 +1,8 @@
>  { lib, stdenv, fetchFromGitHub, libsndfile, libsamplerate, liblo, libjack2 }:
>  
>  stdenv.mkDerivation {
> -  name = "dirt-2018-01-01";
> +  pname = "dirt";
> +  version = "2018-01-01";

```suggestion
  version = "unstable-2018-01-01";
```
