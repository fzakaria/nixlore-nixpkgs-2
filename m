From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:15:10 +0000
Message-ID: <120009.rc617115213@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.157f3eae602f@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.157f3eae602f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617115213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymaven-patch/default.nix b/pkgs/development/python-modules/pymaven-patch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, requests
> +, six
> +, lxml
> +, pytest-cov
> +, pytest
> +, mock
> +}:
> +buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```
