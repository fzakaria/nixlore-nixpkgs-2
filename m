From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.duct-py: init at 0.6.4
Date: Sun, 16 Jul 2023 12:06:29 +0000
Message-ID: <243696.rc1264671551@nixpkgs.nixlore.dev>
In-Reply-To: <243696.patch.d35ec011247a@nixpkgs.nixlore.dev>
References: <243696@nixpkgs.nixlore.dev> <243696.patch.d35ec011247a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243696#discussion_r1264671551
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duct-py/default.nix b/pkgs/development/python-modules/duct-py/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    "test_full_env"
> +  ];

Explain why this test was disabled: "requires networking", "writes to $HOME"
```suggestion
  disabledTests = [
    # <reasons why>
    "test_full_env"
  ];
```
