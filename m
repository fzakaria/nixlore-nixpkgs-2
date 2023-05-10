From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.py-sr25519-bindings: 0.2.0 -> unstable-2023-03-15
Date: Wed, 10 May 2023 18:06:55 +0000
Message-ID: <231103.rc1190245939@nixpkgs.nixlore.dev>
In-Reply-To: <231103.patch.000000012c7b@nixpkgs.nixlore.dev>
References: <231103@nixpkgs.nixlore.dev> <231103.patch.000000012c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231103#discussion_r1190245939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
> @@ -11,26 +11,24 @@
>  
>  buildPythonPackage rec {
>    pname = "py-sr25519-bindings";
> -  version = "0.2.0";
> +  version = "2023-03-15-unstable";

```suggestion
  version = "unstable-2023-03-15";
```
