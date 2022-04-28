From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Thu, 28 Apr 2022 12:14:39 +0000
Message-ID: <170618.rc860817550@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.ae3522a45331@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.ae3522a45331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r860817550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphslib/default.nix b/pkgs/development/python-modules/glyphslib/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    openstep-plist
> +    ufoLib2
> +    unicodedata2
> +  ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "fontTools" "ufoLib2" "openstep_plist" "unicodedata" ];

```suggestion
  pythonImportsCheck = [ "glyphsLib" ];
```
