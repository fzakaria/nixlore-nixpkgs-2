From: "perstarkse" <perstarkse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blinkstick: blinkstick: 1.2.0 -> unstable-2023-05-04
Date: Wed, 16 Aug 2023 19:15:48 +0000
Message-ID: <246177.rc1296329357@nixpkgs.nixlore.dev>
In-Reply-To: <246177.rc1292824818@nixpkgs.nixlore.dev>
References: <246177@nixpkgs.nixlore.dev> <246177.rc1292824818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246177#discussion_r1296329357
X-GitHub-Login: perstarkse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
> @@ -1,35 +1,25 @@
> [...]
> -, fetchPypi
> -, pyusb
> -}:
> +{ lib, buildPythonPackage, fetchFromGitHub, pyusb }:
>  
>  buildPythonPackage rec {
>    pname = "blinkstick";
>    version = "1.2.0";

many thanks @eclairevoyant for the input. I do believe I've addressed the concerns you put forth. If not so, please notify me. First contribution attempt.
