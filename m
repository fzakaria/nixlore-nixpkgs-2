From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjfx-modular-sdk, openjfx-sdk: add OpenJFX SDK
Date: Mon, 26 Apr 2021 00:30:29 +0000
Message-ID: <114559.rc619907156@nixpkgs.nixlore.dev>
In-Reply-To: <114559.patch.3cb1d6633361@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev> <114559.patch.3cb1d6633361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559#discussion_r619907156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -15,8 +15,8 @@ let
>      version = "${major}${update}-${build}";
>  
>      src = fetchurl {

Please use fetchFromGitHub.
