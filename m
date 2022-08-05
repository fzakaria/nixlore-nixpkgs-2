From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.univers: init at 30.7.0
Date: Fri, 05 Aug 2022 23:44:46 +0000
Message-ID: <182562.rc939448108@nixpkgs.nixlore.dev>
In-Reply-To: <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
References: <182562@nixpkgs.nixlore.dev> <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182562#discussion_r939448108
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  dontConfigure = true; # ./configure tries to setup virtualenv and downloads dependencies
> +
> +  pythonImportsCheck = [ "univers" ];
> +
> +  meta = with lib; {
> +    description = "Library for parsing version ranges and expressions";
> +    homepage = "https://github.com/nexB/univers";
> +    license = with licenses; [ asl20 bsd3 mit ];

Could you specify why there are multiple licenses?
