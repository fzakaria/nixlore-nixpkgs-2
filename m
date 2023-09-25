From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Mon, 25 Sep 2023 20:53:49 +0000
Message-ID: <256544.rc1336378853@nixpkgs.nixlore.dev>
In-Reply-To: <256544.rc1334199769@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.rc1334199769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1336378853
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -86,15 +86,67 @@ rec {
> [...]
> +
> +    A call like
> +
> +    ```nix
> +    foldl' op acc₀ [ x₀ x₁ x₂ ... xₙ₋₁ xₙ ]
> +    ```
> +
> +    is semantically the same as

I actually don't think we need to mention the operational semantics. It's not very useful information and pretty much an implementation detail.

I am now using "is (denotationally) equivalent to" though.
