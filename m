From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 15 Dec 2020 09:27:30 +0000
Message-ID: <106599.rc543181147@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc543175407@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc543175407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r543181147
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
> @@ -1,51 +1,64 @@
> [...]
> -let
> -  version = "0.5.0";
> -
> -in stdenv.mkDerivation {
> +mkDerivation rec {
>    pname = "qradiolink";
> -  inherit version;
> +  version = "0.8.5-rc4";

> Does the new version even build with 0.8.5?

The new version of qradiolink? It builds and it's functional if built with gnuradio 3.8. I just wanted to do most of the update myself in this PR because it needed a lot of refactoring and it illustrates the usage of `gnuradio.callPackage`. I won't mind waiting for a non-rc release.
