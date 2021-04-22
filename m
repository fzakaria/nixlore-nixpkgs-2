From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Thu, 22 Apr 2021 18:17:33 +0000
Message-ID: <120009.rc618636541@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.f72f9ff62489@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.f72f9ff62489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618636541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugincode/default.nix b/pkgs/development/python-modules/plugincode/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  propagatedBuildInputs = [
> +    click
> +    commoncode
> +    pluggy
> +  ];
> +
> +  checkInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
