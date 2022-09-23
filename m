From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:12:00 +0000
Message-ID: <177272.rc979067519@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979067519
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,30 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +    ```nix
> +    {
> +      ignoreWarningsPackages = [
> +        "hello.*" # Ignore all warnings from "hello"
> +        "hello.removal" # Ignore warnings of kind "removal" from package "hello"
> +        "hello.python2-eol" # Ignore a specific issue that was given a name (not always the case)
> +        "*.maintainerless" # Ignore all warnings of kind "maintainerless" (currently default)
> +        "*.*" # Ignore *all* warnings (not recommended)

```suggestion
        "*.*" # Ignore *all* warnings (possible but not recommended)
```
