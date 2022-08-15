From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 14:28:20 +0000
Message-ID: <177272.rc945803222@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945803222
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,42 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +
> +-   To temporarily allow ignore all warnings, you can use an environment variable for a single invocation of the nix tools:
> +
> +    ```ShellSession
> +    $ export NIXPKGS_IGNORE_WARNINGS=1
> +    ```
> +
> +-   It is possible to permanently but selectively ignore all warnings from specific packages, while still blocking other warnings by default using the `ignoreWarningsPackages` configuration option in the user configuration file.

```suggestion
-   Permanently but selectively ignore all warnings from specific packages, while still showing other warnings by default, with the `ignoreWarningsPackages` configuration option in the [user configuration file](#chap-packageconfig).
```
