From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: major upgrades
Date: Sun, 04 Apr 2021 11:27:15 +0000
Message-ID: <117452.rc606788011@nixpkgs.nixlore.dev>
In-Reply-To: <117452.rc606786453@nixpkgs.nixlore.dev>
References: <117452@nixpkgs.nixlore.dev> <117452.rc606786453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117452#discussion_r606788011
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
> @@ -26,7 +37,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      aiohttp
>      inflection
> -    pyjwt
> +    pyjwt'

Reverted in d9fd85f9fb883f75e2000785116f2480a40a687f and marked the package as conditionally broken. Annoying for users of the package that don't use it through ha, but there is no way around it.
