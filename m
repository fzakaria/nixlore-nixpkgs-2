From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Thu, 10 Aug 2023 15:45:03 +0000
Message-ID: <244532.rc1290338723@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.d80bf9ad96ca@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.d80bf9ad96ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1290338723
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  unittestCheckHook,
> +  cython,
> +}:
> +buildPythonPackage {
> +  pname = "daqp-python";
> +  version = "0.5.1";

```suggestion
  version = "0.5.1";
  format = "pyproject";
```
https://github.com/darnstrom/daqp/blob/master/interfaces/daqp-python/pyproject.toml
