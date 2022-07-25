From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Mon, 25 Jul 2022 13:30:03 +0000
Message-ID: <180229.rc928886752@nixpkgs.nixlore.dev>
In-Reply-To: <180229.patch.d8c1d56cd474@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.patch.d8c1d56cd474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r928886752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    cryptography
> +    requests
> +   ];
> +
> +  checkInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
