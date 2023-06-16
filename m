From: "khaser" <khaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lime: init at 0.2.0.1
Date: Fri, 16 Jun 2023 11:10:11 +0000
Message-ID: <237973.rc1232110264@nixpkgs.nixlore.dev>
In-Reply-To: <237973.rc1231709288@nixpkgs.nixlore.dev>
References: <237973@nixpkgs.nixlore.dev> <237973.rc1231709288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237973#discussion_r1232110264
X-GitHub-Login: khaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  disabledTestPaths = [
> +    # touches network
> +    "lime/tests/test_lime_text.py"
> +  ];
> +

 Of course, I have added modules listed in [module doc's](https://github.com/marcotcr/lime/blob/master/doc/lime.rst) to `pythonImportsCheck`. Thanks for fast review.
