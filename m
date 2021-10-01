From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamixer: 1.4 -> unstable-2021-03-29
Date: Fri, 01 Oct 2021 14:06:06 +0000
Message-ID: <139961.rc720277802@nixpkgs.nixlore.dev>
In-Reply-To: <139961.rc719800485@nixpkgs.nixlore.dev>
References: <139961@nixpkgs.nixlore.dev> <139961.rc719800485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139961#discussion_r720277802
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pamixer/default.nix b/pkgs/applications/audio/pamixer/default.nix
> @@ -1,20 +1,30 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, boost, libpulseaudio }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, boost, libpulseaudio, installShellFiles }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pamixer";
> -  version = "1.4";
> +  version = "unstable-2021-03-29";

Done.
