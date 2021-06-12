From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Sat, 12 Jun 2021 21:10:06 +0000
Message-ID: <126674.rc650436742@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc650436461@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc650436461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r650436742
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,397 @@
> [...]
> +environment including prebuilt Haskell libraries. However, in this
> +area sacrifices have been made due to self-imposed restrictions in
> +nixpkgs, to lessen the maintenance effort and improve performance.
> +Therefore it may be advantageous to use an alternative to the
> +Haskell infrastructure in nixpkgs for development environments in
> +many cases. The main limitations are that we only provide first-class
> +support for the default compiler (currently GHC 8.10.4) and usually
> +only provide a default and (if different) the latest version of

it's explained later on so I understand that if the package is on stackage, then the version is not necessarily the latest ?
