From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions to remove a package
Date: Tue, 16 Mar 2021 12:14:38 +0000
Message-ID: <116475.rc595112146@nixpkgs.nixlore.dev>
In-Reply-To: <116475.rc594722880@nixpkgs.nixlore.dev>
References: <116475@nixpkgs.nixlore.dev> <116475.rc594722880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116475#discussion_r595112146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -82,6 +82,48 @@ If a security fix applies to both master and a stable release then, similar to r
> [...]
> +1. create a new branch for your change, e.g. `git checkout -b jbidwatcher`
> +1. remove the actual package including it's directory, e.g. `rm -rf pkgs/applications/misc/jbidwatcher`
> +1. remove the package from list of all packages (`pkgs/top-level/all-packages.nix`)
> +1. add error message for package name in `pkgs/top-level/aliases.nix`
> +
> +    For example in this case:
> +    ```
> +    jbidwatcher = throw "jbidwatcher was discontinued in march 2021"; # added 2021-03-15

That was after I wrote this.
