From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] [staging] python3: 3.8 -> 3.9
Date: Sat, 03 Jul 2021 23:31:00 +0000
Message-ID: <128634.rc663421556@nixpkgs.nixlore.dev>
In-Reply-To: <128634.rc663420273@nixpkgs.nixlore.dev>
References: <128634@nixpkgs.nixlore.dev> <128634.rc663420273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128634#discussion_r663421556
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrees/default.nix b/pkgs/development/python-modules/btrees/default.nix
> @@ -5,27 +5,44 @@
> [...]
> -  '';
> -
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "d33323655924192c4ac998d9ee3002e787915d19c1e17a6baf47c9a63d9556e3";
>    };
>  
> +  buildInputs = [

Yep, updated in https://github.com/NixOS/nixpkgs/pull/128634/commits/dfd233ce45c08a9543742d69c6581d7683a6a376.
