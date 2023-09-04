From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gcsa: init at 2.1.0
Date: Mon, 04 Sep 2023 10:38:03 +0000
Message-ID: <253242.rc1314756783@nixpkgs.nixlore.dev>
In-Reply-To: <253242.patch.3774c19728cc@nixpkgs.nixlore.dev>
References: <253242@nixpkgs.nixlore.dev> <253242.patch.3774c19728cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253242#discussion_r1314756783
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcsa/default.nix b/pkgs/development/python-modules/gcsa/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gcsa";
> +  version = "2.1.0";
> +  format = "setuptools";
> +
> +   disable = pythonOlder "3.6";

```suggestion
  disable = pythonOlder "3.6";
```
