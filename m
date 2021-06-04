From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 23:41:26 +0000
Message-ID: <125418.rc645905921@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645366771@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645366771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645905921
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
> @@ -0,0 +1,868 @@
> [...]
> +        if ret.returncode != 0:
> +            raise Exception(f"OCR failed with exit code {ret.returncode}")
> +        model_results.append(ret.stdout.decode("utf-8"))
> +
> +    return model_results
> +
> +
> +class BaseStartCommand:

We can continue on https://matrix.to/#/#nixpkgs-pr-125372:matrix.org and unresolve if need be. I'd like to bounce ideas back and forth some ideas before doing something about. Resolving in the meantime.
