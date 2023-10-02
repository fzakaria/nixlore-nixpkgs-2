From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tbats: init at 1.1.3
Date: Mon, 02 Oct 2023 06:48:47 +0000
Message-ID: <257421.rc1342328540@nixpkgs.nixlore.dev>
In-Reply-To: <257421.patch.5891a8e987b1@nixpkgs.nixlore.dev>
References: <257421@nixpkgs.nixlore.dev> <257421.patch.5891a8e987b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257421#discussion_r1342328540
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tbats/default.nix b/pkgs/development/python-modules/tbats/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, scipy
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tbats";
> +  version = "1.1.3";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
