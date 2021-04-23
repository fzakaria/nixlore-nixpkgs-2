From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Fri, 23 Apr 2021 06:17:30 +0000
Message-ID: <120009.rc618963966@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.3eda68a4762b@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.3eda68a4762b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618963966
X-GitHub-Login: dotlambda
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

Same question as above.
