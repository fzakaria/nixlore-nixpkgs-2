From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Wed, 11 Aug 2021 21:55:34 +0000
Message-ID: <133539.rc687222628@nixpkgs.nixlore.dev>
In-Reply-To: <133539.patch.eb683a5d7753@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.patch.eb683a5d7753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r687222628
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/POT/default.nix b/pkgs/development/python-modules/POT/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, autograd
> +, pytestCheckHook
> +, enableDimensionalityReduction ? false
> +, enableGPU ? false
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "POT";

```suggestion
  pname = "pot";
```

Please follow PEP 503 -> https://nixos.org/manual/nixpkgs/stable/#contributing
