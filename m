From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 2.2.1 -> 3.0.1
Date: Thu, 02 Jul 2020 06:06:57 +0000
Message-ID: <91915.rc448767934@nixpkgs.nixlore.dev>
In-Reply-To: <91915.rc448649839@nixpkgs.nixlore.dev>
References: <91915@nixpkgs.nixlore.dev> <91915.rc448649839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91915#discussion_r448767934
X-GitHub-Login: danieldk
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

Great idea! Looks much better now, thanks!
