From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 01 Nov 2020 19:33:10 +0000
Message-ID: <102378.rc515662086@nixpkgs.nixlore.dev>
In-Reply-To: <102378.patch.3e7d79181309@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.patch.3e7d79181309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r515662086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -8,52 +9,70 @@
> [...]
> +    make -C ../Tests
> +
> +    runHook postCheck
> +  '';
> +
> +  pythonImportCheck = [
> +    "pysvn"
> +  ];

```suggestion
  pythonImportCheck = [ "pysvn" ];
```
