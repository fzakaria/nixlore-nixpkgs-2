From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hdate: init 0.10.2
Date: Thu, 22 Apr 2021 18:28:03 +0000
Message-ID: <120250.rc618643317@nixpkgs.nixlore.dev>
In-Reply-To: <120250.patch.540f69e705aa@nixpkgs.nixlore.dev>
References: <120250@nixpkgs.nixlore.dev> <120250.patch.540f69e705aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120250#discussion_r618643317
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdate/default.nix b/pkgs/development/python-modules/hdate/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace "^2020.5" "^2021"

This substitution lacks a bit of context.

```
pytz = "^2020.5"
```
