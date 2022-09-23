From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:11:18 +0000
Message-ID: <177272.rc979067108@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979067108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,30 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +-   Permanently but selectively ignore some warnings, while still showing others by default, with the `ignoreWarnings` configuration option in the [user configuration file](#chap-packageconfig). Example:
> +
> +    ```nix
> +    {
> +      ignoreWarningsPackages = [
> +        "hello.*" # Ignore all warnings from "hello"
> +        "hello.removal" # Ignore warnings of kind "removal" from package "hello"
> +        "hello.python2-eol" # Ignore a specific issue that was given a name (not always the case)

```suggestion
        "hello.python2-eol" # Ignore a specific issue by its given name (not always available)
```
