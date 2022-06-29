From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Wed, 29 Jun 2022 19:02:05 +0000
Message-ID: <179489.rc910304755@nixpkgs.nixlore.dev>
In-Reply-To: <179489.rc909328866@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.rc909328866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r910304755
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
>  # Fetchers {#chap-pkgs-fetchers}
>  
> -When using Nix, you will frequently need to download source code and other files from the internet. For this purpose, Nix provides the [_fixed output derivation_](https://nixos.org/manual/nix/stable/#fixed-output-drvs) feature and Nixpkgs provides various functions that implement the actual fetching from various protocols and services.
> +Nixpkgs provides fetchers for different protocols and services. Fetcher's are functions that simplify downloading files.

Good catch on the extra apostrophes. Updated.

> Fetchers are functions that simplify downloading files.

What is missing from this? Is it too simplistic?
