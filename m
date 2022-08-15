From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 14:28:57 +0000
Message-ID: <177272.rc945803925@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945803925
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,42 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +    {
> +      ignoreWarningsPackages = [
> +        "hello-1.2.3"
> +      ];
> +    }
> +    ```
> +
> +-   It is also possible to create a custom policy around which warnings to ignore, by overriding the `ignoreWarningsPredicate` configuration option.

```suggestion
-   Create a custom policy as to which warnings to ignore by overriding the `ignoreWarningsPredicate` configuration option.
```
