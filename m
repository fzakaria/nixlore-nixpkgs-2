From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.reportengine: init at 0.30.dev0
Date: Mon, 09 May 2022 14:00:12 +0000
Message-ID: <171979.rc868048297@nixpkgs.nixlore.dev>
In-Reply-To: <171979.patch.4d3d633d5349@nixpkgs.nixlore.dev>
References: <171979@nixpkgs.nixlore.dev> <171979.patch.4d3d633d5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171979#discussion_r868048297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reportengine/default.nix b/pkgs/development/python-modules/reportengine/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "reportengine" ];
> +  checkInputs = [
> +    hypothesis
> +    pandoc
> +    pytestCheckHook
> +  ];

```suggestion
  checkInputs = [
    hypothesis
    pandoc
    pytestCheckHook
  ];

  pythonImportsCheck = [ "reportengine" ];
```
