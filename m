From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: 2.1.20 -> 2.2.258
Date: Mon, 16 Jan 2023 12:24:49 +0000
Message-ID: <210516.rc1071183198@nixpkgs.nixlore.dev>
In-Reply-To: <210516.patch.7c12449a955e@nixpkgs.nixlore.dev>
References: <210516@nixpkgs.nixlore.dev> <210516.patch.7c12449a955e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210516#discussion_r1071183198
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyston-autoload/default.nix b/pkgs/development/python-modules/pyston-autoload/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyston-autoload";
> +  version = "2.3.5";
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit version format;
> +    pname = "pyton_autoload";

> but won't download yet via fetchPypi

```suggestion
    pname = "pyston_autoload";
```
