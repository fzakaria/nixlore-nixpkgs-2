From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oca-port: init at 0.13
Date: Tue, 04 Apr 2023 11:05:11 +0000
Message-ID: <224626.rc1157085803@nixpkgs.nixlore.dev>
In-Reply-To: <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
References: <224626@nixpkgs.nixlore.dev> <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224626#discussion_r1157085803
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oca-port/default.nix b/pkgs/development/python-modules/oca-port/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildPythonPackage rec {
> +    pname = "oca-port";
> +    version = "0.12";
> +
> +    src = fetchPypi {
> +      inherit version;
> +      pname = moduleName;
> +      sha256 = "sha256-adwqnhe5BLo5tsjaLb0XHlTFxSKNutsb6hlTXjA4Wio=";

```suggestion
      hash = "sha256-adwqnhe5BLo5tsjaLb0XHlTFxSKNutsb6hlTXjA4Wio=";
```
The SRI hash is preferred.
