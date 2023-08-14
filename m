From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 12:50:35 +0000
Message-ID: <245243.rc1293417445@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293417445
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -1,77 +1,193 @@
> [...]
> -  * Not end with a period (or any punctuation for that matter).
> -  * Aim to inform while avoiding subjective language.
> -* `meta.license` must be set and fit the upstream license.
> -  * If there is no upstream license, `meta.license` should default to `lib.licenses.unfree`.
> -  * If in doubt, try to contact the upstream developers for clarification.
> -* `meta.mainProgram` must be set when appropriate.
> -* `meta.maintainers` should be set.
> +If you are updating a package’s version, you can use `nixpkgs-review` to make sure all packages that depend on the updated package still compile correctly. The `nixpkgs-review` utility can look for and build all dependencies either based on uncommitted changes with the `wip` option or specifying a GitHub pull request number.

```suggestion
If you are modifying a package, you can use `nixpkgs-review` to make sure all packages that depend on the updated package still compile correctly. The `nixpkgs-review` utility can look for and build all dependencies either based on uncommitted changes with the `wip` option or specifying a GitHub pull request number.
```

I think `nixpkgs-review` is quite useful even when changing things other than the version.
