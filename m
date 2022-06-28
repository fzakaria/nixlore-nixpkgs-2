From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tesla-powerwall: 0.3.17 -> 0.3.18
Date: Tue, 28 Jun 2022 07:30:23 +0000
Message-ID: <179303.rc908134912@nixpkgs.nixlore.dev>
In-Reply-To: <179303.patch.8699200898db@nixpkgs.nixlore.dev>
References: <179303@nixpkgs.nixlore.dev> <179303.patch.8699200898db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179303#discussion_r908134912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tesla-powerwall/default.nix b/pkgs/development/python-modules/tesla-powerwall/default.nix
> @@ -31,12 +34,14 @@ buildPythonPackage rec {
> [...]
>  
> -  pythonImportsCheck = [ "tesla_powerwall" ];
> +  pythonImportsCheck = [
> +    "tesla_powerwall"
> +  ];
>  
> -  meta = {
> +  meta = with lib; {

https://github.com/NixOS/rfcs/pull/120
