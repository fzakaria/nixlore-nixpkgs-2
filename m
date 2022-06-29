From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Wed, 29 Jun 2022 08:09:41 +0000
Message-ID: <179489.rc909328866@nixpkgs.nixlore.dev>
In-Reply-To: <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r909328866
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
>  # Fetchers {#chap-pkgs-fetchers}
>  
> -When using Nix, you will frequently need to download source code and other files from the internet. For this purpose, Nix provides the [_fixed output derivation_](https://nixos.org/manual/nix/stable/#fixed-output-drvs) feature and Nixpkgs provides various functions that implement the actual fetching from various protocols and services.
> +Nixpkgs provides fetchers for different protocols and services. Fetcher's are functions that simplify downloading files.

This is the introduction of the fetchers chapter. While the previous intro certainly wasn't great, you've removed essential information from it. It should answer succinctly:

- What is a fetcher?
- What is the purpose of a fetcher?

Furthermore, please fix a pervasive spelling mistake.

```diff
-fetcher's
+fetchers
```

"fetcher's" has a possessive meaning. Example: a fetcher's hash makes sure [...]
The plural is just "fetchers".
