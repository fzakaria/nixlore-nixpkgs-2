From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyrender: init at 0.1.45
Date: Sun, 27 Aug 2023 04:59:21 +0000
Message-ID: <202434.rc1306599815@nixpkgs.nixlore.dev>
In-Reply-To: <202434.patch.4a4017d9a134@nixpkgs.nixlore.dev>
References: <202434@nixpkgs.nixlore.dev> <202434.patch.4a4017d9a134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202434#discussion_r1306599815
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrender/default.nix b/pkgs/development/python-modules/pyrender/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    trimesh
> +  ];
> +
> +  pythonImportsCheck = [ "pyrender" ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
