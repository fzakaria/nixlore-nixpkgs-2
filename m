From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 2.2.1 -> 3.0.1
Date: Wed, 01 Jul 2020 22:32:49 +0000
Message-ID: <91915.rc448649839@nixpkgs.nixlore.dev>
In-Reply-To: <91915.patch.7a983c6c208b@nixpkgs.nixlore.dev>
References: <91915@nixpkgs.nixlore.dev> <91915.patch.7a983c6c208b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91915#discussion_r448649839
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -1,41 +1,76 @@
> [...]
> +, requests
>  , numpy
> +, sacremoses
> +, sentencepiece
> +, timeout-decorator
> +, tokenizers
> +, tqdm
>  , pytest

```suggestion
, pytestCheckHook
```
I suggest using pytestCheckHook. Makes these disables cleaner.
