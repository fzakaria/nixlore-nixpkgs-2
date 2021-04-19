From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions to remove a package
Date: Mon, 19 Apr 2021 03:07:30 +0000
Message-ID: <116475.rc615516723@nixpkgs.nixlore.dev>
In-Reply-To: <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
References: <116475@nixpkgs.nixlore.dev> <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116475#discussion_r615516723
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -82,6 +82,52 @@ If a security fix applies to both master and a stable release then, similar to r
> [...]
> +    ```
> +    jbidwatcher = throw "jbidwatcher was discontinued in march 2021"; # added 2021-03-15
> +    ```
> +
> +    The throw message should explain in short why the package was removed for users that still have it installed.
> +
> +1. Test if the changes introduced any issues with `nix-env -qaP -f . --show-trace`. It should show the list of packages and not an error.
> +1. Commit the changes. Explain again why the package was removed. When it was declared discontinued upstream, add a link to the source.

```suggestion
1. Commit the changes. Explain again why the package was removed. If it was declared discontinued upstream, add a link to the source.
```
