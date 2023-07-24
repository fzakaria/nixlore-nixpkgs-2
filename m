From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Mon, 24 Jul 2023 13:08:58 +0000
Message-ID: <243049.rc1272241380@nixpkgs.nixlore.dev>
In-Reply-To: <243049.patch.1ce7106b9e49@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev> <243049.patch.1ce7106b9e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#discussion_r1272241380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt5-stubs/default.nix b/pkgs/development/python-modules/pyqt5-stubs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "PyQt5-stubs";
> +  version = "5.15.6.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-kScKwj6/OKHcBM2XqoUs0Ir4Lcg5EA5Tla8UR+Pplwc=";
> +  };
> +

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
    pytest-xvfb
  ];

  disabledTests = [
    "test_files"
  ];

```

https://github.com/NixOS/nixpkgs/pull/239052/files#diff-9544024dc87c298019704cf17d7ab7ac75e8cd281ff5f929689b764f1b109c9dR41-R48
