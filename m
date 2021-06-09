From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Wed, 09 Jun 2021 12:01:19 +0000
Message-ID: <126319.rc648233300@nixpkgs.nixlore.dev>
In-Reply-To: <126319.patch.d2b06a1c2d6c@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev> <126319.patch.d2b06a1c2d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#discussion_r648233300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wled/default.nix b/pkgs/development/python-modules/wled/default.nix
> @@ -36,10 +42,17 @@ buildPythonPackage rec {
> [...]
> +      --replace "--cov" ""
> +  '';
> +
>    pythonImportsCheck = [ "wled" ];
>  
>    meta = with lib; {
> -    description = "Asynchronous Python client for WLED";
> +    description = "Python client for WLED";

https://github.com/frenck/python-wled/blob/v0.5.0/pyproject.toml#L4
