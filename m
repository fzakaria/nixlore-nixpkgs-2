From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tcxreader: init at 0.4.1
Date: Tue, 06 Sep 2022 15:46:37 +0000
Message-ID: <190004.rc963874482@nixpkgs.nixlore.dev>
In-Reply-To: <190004.patch.e9ae1818e34a@nixpkgs.nixlore.dev>
References: <190004@nixpkgs.nixlore.dev> <190004.patch.e9ae1818e34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190004#discussion_r963874482
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tcxreader/default.nix b/pkgs/development/python-modules/tcxreader/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tcxreader";
> +  version = "0.4.1";
> +  format = "setuptools";

```suggestion
```
It's default.
