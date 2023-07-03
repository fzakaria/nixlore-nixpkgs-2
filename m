From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Mon, 03 Jul 2023 13:32:30 +0000
Message-ID: <240183.rc1250903062@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.dc172aee9bd9@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.dc172aee9bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1250903062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tskit/default.nix b/pkgs/development/python-modules/tskit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    numpy
> +    jsonschema
> +    svgwrite
> +  ];
> +
> +  doCheck = false;
> +  # Pypi does not include test folder and too complex to compile from GitHub source
> +  # will ask upstream to include tests in pypi

```suggestion
  # Pypi does not include test folder and too complex to compile from GitHub source
  # will ask upstream to include tests in pypi
  doCheck = false;
```
