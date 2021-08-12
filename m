From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Thu, 12 Aug 2021 09:46:17 +0000
Message-ID: <131526.rc687559020@nixpkgs.nixlore.dev>
In-Reply-To: <131526.patch.7f61f9720de6@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.patch.7f61f9720de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r687559020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dragonfly/default.nix b/pkgs/development/python-modules/dragonfly/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  # because of the missing dependencies for some of the engines.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "dragonfly" ];
> +
> +  meta = with lib; {
> +    description =
> +      "Speech recognition framework allowing powerful Python-based scripting";

```suggestion
    description = "Speech recognition framework allowing powerful Python-based scripting";
```
