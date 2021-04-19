From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions to remove a package
Date: Mon, 19 Apr 2021 03:06:47 +0000
Message-ID: <116475.rc615516532@nixpkgs.nixlore.dev>
In-Reply-To: <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
References: <116475@nixpkgs.nixlore.dev> <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116475#discussion_r615516532
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -82,6 +82,52 @@ If a security fix applies to both master and a stable release then, similar to r
> [...]
> +### Steps to remove a package from nixpkgs
> +
> +We use jbidwatcher as an example for a discontinued project here.
> +
> +1. Have nixpkgs checked out locally and up to date.
> +1. Create a new branch for your change, e.g. `git checkout -b jbidwatcher`
> +1. Remove the actual package including it's directory, e.g. `rm -rf pkgs/applications/misc/jbidwatcher`
> +1. Remove the package from list of all packages (`pkgs/top-level/all-packages.nix`).

```suggestion
1. Remove the package from the list of all packages (`pkgs/top-level/all-packages.nix`).
```
