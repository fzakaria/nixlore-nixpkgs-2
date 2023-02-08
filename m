From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 08 Feb 2023 21:01:48 +0000
Message-ID: <194345.rc1100676227@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1099475491@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1099475491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1100676227
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +```shellSession
> +nix-build -E 'with import <nixpkgs> {}; mkBinaryCache { rootPaths = [hello]; }'
> +```
> +
> +```shellSession
> +/nix/store/cc0562q828rnjqjyfj23d5q162gb424g-binary-cache
> +```

Four spaces should be identical to a plain fenced code block when rendered (and is AFAICT). I favor fenced code blocks because they work for all text, even with newlines, and I don't like mixing two equivalent ways of doing things. Plain vs. `shellSession` makes no difference in rendering in this case.
