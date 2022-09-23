From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:08:04 +0000
Message-ID: <177272.rc979065298@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979065298
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,30 @@ There are several ways to tweak how Nix handles a package which has been marked
>  
>      Note that `permittedInsecurePackages` is only checked if `allowInsecurePredicate` is not specified.
>  
> +## Installing packages with warnings {#sec-ignore-warnings}
> +
> +There are several ways to tweak how Nix handles a package for which there are warnings.
> +
> +-   Temporarily ignore all warnings with an environment variable:

```suggestion
-   Temporarily ignore all warnings using an environment variable:
```
