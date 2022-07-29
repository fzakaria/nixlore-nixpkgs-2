From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Fri, 29 Jul 2022 18:12:11 +0000
Message-ID: <182814.rc933511102@nixpkgs.nixlore.dev>
In-Reply-To: <182814.patch.2a12c578f443@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev> <182814.patch.2a12c578f443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#discussion_r933511102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/viv-utils/default.nix b/pkgs/development/python-modules/viv-utils/default.nix
> @@ -1,45 +1,78 @@
> [...]
> -    "viv_utils"
> +  checkInputs = [
> +    black
> +    isort
> +    mypy
> +    pycodestyle
> +    pytest
> +    pytest-instafail

```suggestion
```
instant failing tests are annoying if there are multiple
