From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyppeteer: enable tests
Date: Mon, 24 May 2021 02:01:22 +0000
Message-ID: <124201.rc637643205@nixpkgs.nixlore.dev>
In-Reply-To: <124201.patch.b62d2a5eca05@nixpkgs.nixlore.dev>
References: <124201@nixpkgs.nixlore.dev> <124201.patch.b62d2a5eca05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124201#discussion_r637643205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyppeteer/default.nix b/pkgs/development/python-modules/pyppeteer/default.nix
> @@ -1,25 +1,93 @@
> [...]
> +    "tests/test_input.py"
> +    "tests/test_launcher.py"
> +    "tests/test_network.py"
> +    "tests/test_page.py"
> +    "tests/test_pyppeteer.py"
> +    "tests/test_target.py"
> +    "tests/test_tracing.py"
> +    "tests/test_worker.py"

Please add a comment why you disabled those tests.
