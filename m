From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 16:26:46 +0000
Message-ID: <241537.rc1257509509@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1257391134@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1257391134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257509509
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, scikit-learn
> +, scipy
> +, serverfiles
> +, xlrd
> +, xlsxwriter
> +}:
> +
> +buildPythonPackage rec {

```
       error: orange3 should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```
