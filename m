From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sun, 15 Nov 2020 09:29:49 +0000
Message-ID: <89793.rc523732698@nixpkgs.nixlore.dev>
In-Reply-To: <89793.r530781014@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.r530781014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r523732698
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_apputils/default.nix b/pkgs/development/python-modules/google_apputils/default.nix
> @@ -30,6 +30,8 @@ buildPythonPackage rec {
>    # ERROR:root:Trying to access flag test_tmpdir before flags were parsed.
>    doCheck = false;
>  
> +  dontUsePythonRecompileBytecode = true;

This can be removed, see #103089.
