From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Mon, 25 Jul 2022 13:56:40 +0000
Message-ID: <126674.rc928915880@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc923885502@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc923885502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r928915880
X-GitHub-Login: sternenseemann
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

I've changed it to `markUnbroken` now, I think just documenting one of the two is better, since it implies deprecation of the other subtly.
