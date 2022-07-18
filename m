From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Mon, 18 Jul 2022 21:41:43 +0000
Message-ID: <126674.rc923885502@nixpkgs.nixlore.dev>
In-Reply-To: <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r923885502
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +much smaller closure size.
> +
> +`markBroken drv`
> +: Sets the `broken` flag to `true` for `drv`.
> +
> +`unmarkBroken drv`
> +: Set the `broken` flag to `false` for `drv`.
> +

You left out `markUnbroken` how could you do this to me?
The simultaneous existence of both those function names is a constant source of joy for me.
