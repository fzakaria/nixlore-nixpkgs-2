From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedv: 1.8.3.1 -> 1.8.4
Date: Tue, 01 Nov 2022 00:06:08 +0000
Message-ID: <198852.rc1009967311@nixpkgs.nixlore.dev>
In-Reply-To: <198852.patch.4fe2fe1a5123@nixpkgs.nixlore.dev>
References: <198852@nixpkgs.nixlore.dev> <198852.patch.4fe2fe1a5123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198852#discussion_r1009967311
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -1,30 +1,19 @@
>  { lib, stdenv, fetchFromGitHub, fetchurl, cmake, codec2 }:
>  
> -let

Without this, CMake attempts to fetch the data during the build on my machine (NixOS on x86-64) and fails.
