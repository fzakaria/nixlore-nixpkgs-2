From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seasonal: init at 0.3.1
Date: Mon, 02 Oct 2023 06:08:59 +0000
Message-ID: <256348.rc1342305537@nixpkgs.nixlore.dev>
In-Reply-To: <256348.patch.5e6b138f309e@nixpkgs.nixlore.dev>
References: <256348@nixpkgs.nixlore.dev> <256348.patch.5e6b138f309e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256348#discussion_r1342305537
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seasonal/default.nix b/pkgs/development/python-modules/seasonal/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "seasonal";
> +  version = "0.3.1";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
