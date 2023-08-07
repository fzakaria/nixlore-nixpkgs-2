From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Mon, 07 Aug 2023 13:31:52 +0000
Message-ID: <247424.rc1285873273@nixpkgs.nixlore.dev>
In-Reply-To: <247424@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1285873273
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -196,7 +196,20 @@
> [...]
> +  6. options (e.g. `extraModules`);
> +  7. Boolean flags (e.g. `enableSDL`);
> +  8. `buildPackages`;
> +  9. Darwin-related arguments (e.g. `darwin`, `IOKit`, `Metal`).
> +
> +  Each item is optional, in the sense it should not be included when not needed (e.g. if there is no need for `buildPackages`, then it should not be included).
> +
> +  Inside each item of the hierarchy above, the arguments should be in "ASCIIbetical" order, (e.g. `SDL` comes before `Xaw3d`, that comes before `alsa-lib`, that comes before `assemblyscript`).

```suggestion
  Inside each item of the hierarchy above, the arguments should be in "ASCIIbetical" order.
  Example:`SDL`, `Xaw3d`, `alsa-lib`, `assemblyscript`.
```

Just make a concrete example, avoid filling words that don't convey information - that it easier to scan. 

Is there a particular reason for this oddly specific convention though?
