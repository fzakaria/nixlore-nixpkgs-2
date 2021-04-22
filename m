From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snapcast: 2.1.2 -> 2.1.3
Date: Thu, 22 Apr 2021 13:46:33 +0000
Message-ID: <120213.rc618416444@nixpkgs.nixlore.dev>
In-Reply-To: <120213.patch.2bfeb38f6bf8@nixpkgs.nixlore.dev>
References: <120213@nixpkgs.nixlore.dev> <120213.patch.2bfeb38f6bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120213#discussion_r618416444
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snapcast/default.nix b/pkgs/development/python-modules/snapcast/default.nix
> @@ -1,24 +1,32 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-ILBleqxEO7wTxAw/fvDW+4O4H4XWV5m5WWtaNeRBr4g=";
> +  src = fetchFromGitHub {
> +    owner = "happyleavesaoc";
> +    repo = "python-snapcast";
> +    # The current release has a wrong tag, missing period 2.13 instead 2.1.3

https://github.com/happyleavesaoc/python-snapcast/issues/39
