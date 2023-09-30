From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/test-driver: modernize project setup and switch to new, stricter linting/type checking settings
Date: Sat, 30 Sep 2023 08:38:51 +0000
Message-ID: <258165.rc1341930972@nixpkgs.nixlore.dev>
In-Reply-To: <258165.patch.a1f01abe53e9@nixpkgs.nixlore.dev>
References: <258165@nixpkgs.nixlore.dev> <258165.patch.a1f01abe53e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258165#discussion_r1341930972
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -1,11 +1,12 @@
> -from pathlib import Path
>  import argparse
> -import ptpython.repl
>  import os
>  import time
> +from pathlib import Path
> +
> +import ptpython.repl

Those re-orderings are performed by ruff import sorting feature.
