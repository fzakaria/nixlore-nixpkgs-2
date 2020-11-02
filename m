From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imantics: init at 0.1.12
Date: Mon, 02 Nov 2020 09:09:00 +0000
Message-ID: <102442.rc515828313@nixpkgs.nixlore.dev>
In-Reply-To: <102442.patch.daff28982072@nixpkgs.nixlore.dev>
References: <102442@nixpkgs.nixlore.dev> <102442.patch.daff28982072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102442#discussion_r515828313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sphinx_rtd_theme
> +    lxml
> +    xmljson
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "'opencv-python>=3'," ""

```suggestion
      --replace "'opencv-python>=3'," "'opencv-python'"
```
