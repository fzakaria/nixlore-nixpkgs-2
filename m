From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Oct 2022 07:56:45 +0000
Message-ID: <177272.rc991940801@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r991940801
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -169,6 +171,30 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +    ```
> +
> +-   Permanently but selectively ignore some warnings, while still showing others by default, using the `ignoreWarnings` configuration option in the [user configuration file](#chap-packageconfig). Example:
> +
> +    ```nix
> +    {
> +      ignoreWarnings = [
> +        "hello.*" # Ignore all warnings emitted from the "hello" package

Is this based on name, pname, attrname, ..?

EDIT: my point is that this should be clear in the docs, of course I can look at the implementation to find out myself :)
