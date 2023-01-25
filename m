From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 13:28:57 +0000
Message-ID: <212282.rc1086641221@nixpkgs.nixlore.dev>
In-Reply-To: <212282.patch.a010129bf87c@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.patch.a010129bf87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086641221
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/pkg-config.section.md b/doc/languages-frameworks/pkg-config.section.md
> @@ -0,0 +1,9 @@
> [...]
> +
> +*pkg-config* is a unified interface for declaring and querying built C/C++ libraries.
> +
> +Nixpkgs provides a couple of facilities for working with this tool.
> +
> + - A [setup hook](#setup-hook-pkg-config) bundled with in the `pkg-config` package, to bring a derivation's declared build inputs into the environment.
> + - The [`validatePkgConfig` setup hook](https://nixos.org/manual/nixpkgs/stable/#validatepkgconfig), for packages that provide pkg-config modules.
> + - The `pkg-configPackages` package set: a set of aliases, named after the modules they provide. This is meant to be used by language-to-nix integrations. Hand-written packages should use the normal Nixpkgs attribute name instead.

The policy for hand written packages is of course hard to enforce, so it the question is if we should have a non-enforceable policy?
