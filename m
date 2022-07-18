From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Mon, 18 Jul 2022 21:18:02 +0000
Message-ID: <126674.rc923868061@nixpkgs.nixlore.dev>
In-Reply-To: <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r923868061
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +
> +The secondary purpose is to provide support for Haskell development environment
> +including prebuilt Haskell libraries. However, in this area sacrifices have been
> +made due to self-imposed restrictions in nixpkgs, to lessen the maintenance
> +effort and improve performance. Therefore, it may be advantageous to use an
> +alternative to the Haskell infrastructure in nixpkgs for development
> +environments in some cases. The main limitations are that we only provide
> +first-class support for the default compiler (currently GHC 8.10.7) and usually

```suggestion
first-class support for the default compiler (currently GHC 9.0.2) and usually
```

or maybe we remove this line? I feel like it will bite us over and over?
