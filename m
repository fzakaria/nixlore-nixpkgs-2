From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 03 Jan 2024 18:43:25 +0000
Message-ID: <234651.rc1440798395@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1210864554@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1210864554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1440798395
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +```nix
> +{
> +  mkLocalDerivation = callPackage ../path/to/local-derivation { };
> +}
> +```
> +
> +A list of functions to modify the resulting derivation can be specified after the base builder. Modifications such as overriding and `extendDerivation` can be applied there.

My fault. The anchor in the form `function-library-<long attribute path>` is also automatically generated. E. g. `function-library-lib.customisation.extendMkDerivation`.

This usage is very hard to discover, as the documentation is missing, and the manual provides no hyperlink in the title of each function document.
