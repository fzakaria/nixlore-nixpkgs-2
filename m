From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Tue, 18 Apr 2023 03:03:02 +0000
Message-ID: <212795.rc1169439972@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166989989@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166989989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1169439972
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -50,8 +52,10 @@ buildPythonPackage rec {
>      cffi
>    ] ++ [
>      rustPlatform.cargoSetupHook



It appears that you have applied this suggestion.
