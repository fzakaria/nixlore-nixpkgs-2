From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Fri, 23 Apr 2021 06:56:38 +0000
Message-ID: <120009.rc618982743@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc618963966@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc618963966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618982743
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spdx-tools/default.nix b/pkgs/development/python-modules/spdx-tools/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = lib.optionals (pythonAtLeast "3.9") [
> +    "test_json_parser"
> +    "test_xml_parser"
> +    "test_yaml_parser"
> +  ];

https://github.com/spdx/tools-python/issues/158
