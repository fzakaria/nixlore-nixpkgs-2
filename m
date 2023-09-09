From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sat, 09 Sep 2023 03:06:01 +0000
Message-ID: <254114.rc1320467026@nixpkgs.nixlore.dev>
In-Reply-To: <254114.patch.df75e9a41998@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev> <254114.patch.df75e9a41998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#discussion_r1320467026
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "uqbar";
> +  version = "0.7.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-cEhWXGtMSXVjT5QigDedjT/lwYQnVqPCE5vbctXWznk=";

```suggestion
    hash = "sha256-cEhWXGtMSXVjT5QigDedjT/lwYQnVqPCE5vbctXWznk=";
```
