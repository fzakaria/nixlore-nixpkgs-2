From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 04 Jun 2022 18:00:33 +0000
Message-ID: <175919.rc889600029@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.1646a144f4ef@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.1646a144f4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889600029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segno/default.nix b/pkgs/development/python-modules/segno/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sphinx_rtd_theme
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pypng
> +    pyzbar
> +  ];

```suggestion
  ];

  pythonImportsCheck = [ "segno" ];
```
