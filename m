From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dns-lexicon: init at 3.14.1 and add aviallon to maintainers
Date: Thu, 21 Sep 2023 03:58:00 +0000
Message-ID: <255084.rc1332410912@nixpkgs.nixlore.dev>
In-Reply-To: <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
References: <255084@nixpkgs.nixlore.dev> <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255084#discussion_r1332410912
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dns-lexicon/default.nix b/pkgs/development/python-modules/dns-lexicon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pytestFlagsArray = [
> +    "tests/"
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/providers/test_auto.py"
> +    "tests/providers/test_namecheap.py"
> +  ];

```suggestion
  ];

  pythonImportsCheck = [
    "lexicon"
  ];
```
