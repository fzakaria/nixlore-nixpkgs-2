From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 31 Aug 2022 09:45:52 +0000
Message-ID: <188970.rc959385305@nixpkgs.nixlore.dev>
In-Reply-To: <188970@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r959385305
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  # Needs to explicitly set PYTHONPATH when using.
> +  #pythonImportsCheck = [ "openmm.app" ];
> +
> +  meta = with lib; {
> +    description =
> +      "Toolkit for molecular simulation using high performance GPU code";

This is why I don't like `nixfmt`. :^)
```suggestion
    description = "Toolkit for molecular simulation using high performance GPU code";
```
