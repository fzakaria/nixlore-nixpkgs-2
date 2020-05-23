From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: pythonPackages.virtualenv: 16.7.9 -> 20.0.21 fix #66366
Date: Sat, 23 May 2020 08:04:01 +0000
Message-ID: <88613.rc429525410@nixpkgs.nixlore.dev>
In-Reply-To: <88613.rc429524038@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev> <88613.rc429524038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613#discussion_r429525410
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -1,25 +1,54 @@
> [...]
> +    sha256 = "1kxnxxwa25ghlkpyrxa8pi49v87b7ps2gyla7d1h6kbz9sfn45m1";
> +
>    };
>  
> -  # Doubt this is needed - FRidh 2017-07-07
> -  pythonPath = [ recursivePthLoader ];
> +  buildInputs = [
> +    setuptools_scm

done in https://github.com/NixOS/nixpkgs/pull/88613/commits/84311da1a3db421e328b10e85b27449b67fbc367
