From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Fri, 22 Sep 2023 03:30:24 +0000
Message-ID: <256009.rc1333839561@nixpkgs.nixlore.dev>
In-Reply-To: <256009.patch.704910aa640a@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.patch.704910aa640a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1333839561
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-SXHGoBD3fxR+zb7JWT8tkYfD+2Nliw9ewI9Me+I4dCU=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/MoshiBin/ssdpy/releases/tag/${version}";
> +    description = "A lightweight, compatible SSDP library for Python.";

```suggestion
    description = "A lightweight, compatible SSDP library for Python";
```
