From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Mon, 13 Mar 2023 19:43:47 +0000
Message-ID: <142301.rc1134540978@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.62c932713560@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.62c932713560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r1134540978
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
> @@ -35,6 +35,10 @@ buildPythonPackage rec {
>      colorlog
>    ];
>  
> +  propagatedNativeBuildInputs = [
> +    smbus-cffi

Also, this doesn't seem to be necessary.
