From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pylibmc: 1.6.1 -> 1.6.2
Date: Sat, 06 Aug 2022 17:51:48 +0000
Message-ID: <185359.rc939556020@nixpkgs.nixlore.dev>
In-Reply-To: <185359.patch.4244408aa6ea@nixpkgs.nixlore.dev>
References: <185359@nixpkgs.nixlore.dev> <185359.patch.4244408aa6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185359#discussion_r939556020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibmc/default.nix b/pkgs/development/python-modules/pylibmc/default.nix
> @@ -1,23 +1,45 @@
> [...]
>  
> +  pythonImportsCheck = [
> +    "pylibmc"
> +  ];
> +
>    meta = with lib; {
>      description = "Quick and small memcached client for Python";
>      homepage = "http://sendapatch.se/projects/pylibmc/";

```suggestion
    homepage = "https://sendapatch.se/projects/pylibmc/";
```
