From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sun, 15 Nov 2020 09:26:13 +0000
Message-ID: <89793.rc523732326@nixpkgs.nixlore.dev>
In-Reply-To: <89793.r530781014@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.r530781014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r523732326
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/tools.nix b/pkgs/data/fonts/noto-fonts/tools.nix
> @@ -70,6 +70,8 @@ buildPythonPackage rec {
>      cp -r third_party $out
>    '';
>  
> +  dontUsePythonRecompileBytecode = true;

This can be removed, see https://github.com/NixOS/nixpkgs/pull/103089.
