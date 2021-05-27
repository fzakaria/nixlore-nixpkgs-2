From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 17:58:27 +0000
Message-ID: <122728.rc640847282@nixpkgs.nixlore.dev>
In-Reply-To: <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640847282
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +In this section we create the PR for merging `haskell-updates` into `master`.
> +
> +1.  Make sure the `haskell-updates` branch is up-to-date with `master`.
> +
> +1.  Update the Stackage Nightly resolver used by Nixpkgs and create a commit:
> +
> +    ```console
> +    $ maintainers/scripts/haskell/update-stackage.sh --do-commit

This invocation doesn't depend on `.` in `PATH`.

```suggestion
    $ ./maintainers/scripts/haskell/update-stackage.sh --do-commit
```
