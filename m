From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 12:07:44 +0000
Message-ID: <242135.rc1257470974@nixpkgs.nixlore.dev>
In-Reply-To: <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257470974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -577,12 +629,13 @@ def shell_interact(self, address: Optional[str] = None) -> None:
> [...]
> -        The shell can be exited with Ctrl+D. Note that Ctrl+C is not allowed to be used.
> -        QEMU's stdout is read line-wise.
> -
> -        Should only be used during test development, not in the production test."""
> +        """
> +        Allows you to directly interact with QEMU's stdin.
> +        This should only be used during test development, not in production
> +        tests.

```suggestion
        This is for use with the interactive test driver, not for production tests, which run unattended. 
```
