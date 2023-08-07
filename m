From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 07 Aug 2023 17:36:40 +0000
Message-ID: <245527.rc1286197495@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1286197495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/capstone4.nix b/pkgs/development/python-modules/capstone/capstone4.nix
> @@ -0,0 +1,39 @@
> [...]
> +, capstone_4
> +, stdenv
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "capstone";
> +  version = lib.getVersion capstone_4;

```suggestion
  inherit (capstone_4) version src;
```
