From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Mon, 17 Apr 2023 09:43:48 +0000
Message-ID: <212795.rc1168439789@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166989989@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166989989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1168439789
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -50,8 +52,10 @@ buildPythonPackage rec {
>      cffi
>    ] ++ [
>      rustPlatform.cargoSetupHook

Good point. That is what I was missing.
