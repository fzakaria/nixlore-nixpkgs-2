From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.hbmqtt: needs setuptools at runtime
Date: Sat, 07 Nov 2020 15:33:38 +0000
Message-ID: <103058.rc519188941@nixpkgs.nixlore.dev>
In-Reply-To: <103058.rc519121102@nixpkgs.nixlore.dev>
References: <103058@nixpkgs.nixlore.dev> <103058.rc519121102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103058#discussion_r519188941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hbmqtt/default.nix b/pkgs/development/python-modules/hbmqtt/default.nix
> @@ -12,7 +12,9 @@ buildPythonPackage rec {
>      sha256 = "1n9c8yj11npiq9qxivwmfhib1qkjpcyw42a7q0w641bdrz3x6r37";
>    };
>  
> -  propagatedBuildInputs = [ transitions websockets passlib docopt pyyaml ];
> +  propagatedBuildInputs = [
> +    transitions websockets passlib docopt pyyaml setuptools

```
pythonImportsCheck = [ "hbmqtt_pub" ];
```
