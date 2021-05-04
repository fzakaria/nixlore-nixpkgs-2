From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:33:03 +0000
Message-ID: <121648.rc625536980@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.66534789b05a@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.66534789b05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625536980
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -1,41 +1,39 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "markdown-it-py";
> -  version = "0.6.2";
> +  version = "1.0.0";
>  
>    disabled = pythonOlder "3.7";

Python > 3.6, see [here](https://github.com/executablebooks/markdown-it-py/blob/master/setup.cfg#L34).
