From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 12:14:30 +0000
Message-ID: <242135.rc1257472010@nixpkgs.nixlore.dev>
In-Reply-To: <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257472010
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -864,12 +987,9 @@ def screen_matches(last: bool) -> bool:
> [...]
> -        For each reads,
> -
> -        If timeout is None, timeout is infinite.
> -
> -        `timeout` is in seconds.
> +        Wait until the supplied regular expressions match a line of the
> +        serial console output.
> +        This method is useful when OCR is not possible or accurate enough.

```suggestion
        This method is useful when OCR is not possible or inaccurate.
```
