From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Fri, 29 Jul 2022 00:52:28 +0000
Message-ID: <179489.rc932781692@nixpkgs.nixlore.dev>
In-Reply-To: <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r932781692
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
> +  url = "http://www.example.org/hello-1.1.tar.gz";
> +  sha256 = "";
> +};
> +```
> +
> +Hash mismatches generate an error message containing the correct sha256.
> +
> +A similar problem arises while testing changes to a fetcher's implementation. If the output of the derivation already exists in the nix store or cache, test failures can go undetected. The [`invalidateFetcherByDrvHash`](#tester-invalidateFetcherByDrvHash) function helps prevent reusing cached derivations.

```suggestion
A similar problem arises while testing changes to a fetcher's implementation. If the output of the derivation already exists in the Nix store, test failures can go undetected. The [`invalidateFetcherByDrvHash`](#tester-invalidateFetcherByDrvHash) function helps prevent reusing cached derivations.
```
