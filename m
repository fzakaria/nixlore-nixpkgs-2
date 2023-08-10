From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-python-api: init at 0.0.3
Date: Thu, 10 Aug 2023 15:09:50 +0000
Message-ID: <244551.rc1290284905@nixpkgs.nixlore.dev>
In-Reply-To: <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
References: <244551@nixpkgs.nixlore.dev> <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244551#discussion_r1290284905
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-python-api/default.nix b/pkgs/development/python-modules/zephyr-python-api/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "zephyr-python-api";
> +  version = "0.0.3";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "33d29fd11b6849e0c5000800ba4b3e124f9683938cf2a99ddde0e86808006b70";

```suggestion
    hash = "sha256-xxx";
```
Please use SRI hash.
https://nixos.org/manual/nixpkgs/stable/#fetchurl
