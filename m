From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blinkstick: blinkstick: 1.2.0 -> unstable-2023-05-04
Date: Sun, 10 Sep 2023 21:29:21 +0000
Message-ID: <246177.rc1320864159@nixpkgs.nixlore.dev>
In-Reply-To: <246177.patch.ff16588aa6a5@nixpkgs.nixlore.dev>
References: <246177@nixpkgs.nixlore.dev> <246177.patch.ff16588aa6a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246177#discussion_r1320864159
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
> @@ -1,35 +1,25 @@
> [...]
> -, pyusb
> -}:
> +{ lib, buildPythonPackage, fetchFromGitHub, pyusb }:
>  
>  buildPythonPackage rec {
>    pname = "blinkstick";
> -  version = "1.2.0";
> +  version = "unstable-2023-05-04";

```suggestion
  format = "setuptools";

```
