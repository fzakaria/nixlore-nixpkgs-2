From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.domeneshop: init at 0.4.2
Date: Sun, 07 Aug 2022 19:02:53 +0000
Message-ID: <185494.rc939709542@nixpkgs.nixlore.dev>
In-Reply-To: <185494.patch.0acdbd8c6b61@nixpkgs.nixlore.dev>
References: <185494@nixpkgs.nixlore.dev> <185494.patch.0acdbd8c6b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185494#discussion_r939709542
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/domeneshop/default.nix b/pkgs/development/python-modules/domeneshop/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # There are none
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "domeneshop" ];
> +
> +  meta = with lib; {
> +    description = "Python 3 library for working with the Domeneshop API";

Opinionated change as Python 2 is EOL.

```suggestion
    description = "Python library for working with the Domeneshop API";
```
