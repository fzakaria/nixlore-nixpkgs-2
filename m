From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Mon, 14 Jun 2021 17:47:31 +0000
Message-ID: <126319.rc651152847@nixpkgs.nixlore.dev>
In-Reply-To: <126319.rc648233300@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev> <126319.rc648233300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#discussion_r651152847
X-GitHub-Login: SuperSandro2000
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

```suggestion
    description = "Asynchronous Python client for WLED";
```

@fabaff I think we want to keep the original description here.
