From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sun, 15 Nov 2020 09:30:10 +0000
Message-ID: <89793.rc523732750@nixpkgs.nixlore.dev>
In-Reply-To: <89793.r530781014@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.r530781014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r523732750
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proboscis/default.nix b/pkgs/development/python-modules/proboscis/default.nix
> @@ -12,6 +12,8 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ nose ];
>    doCheck = false;
>  
> +  dontUsePythonRecompileBytecode = true;

This can be removed, see #103089.
