From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Mon, 09 Oct 2023 08:53:57 +0000
Message-ID: <240531.rc1350024606@nixpkgs.nixlore.dev>
In-Reply-To: <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1350024606
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +A module is a function that produces part of the configuration.
> +
> +A module can be written using multiple, similar [syntaxes](#module-syntax), which are converted internally to the most general syntax, which is a function that returns an attribute set with specific attribute names.
> +
> +These attributes, the [module attributes] are then processed in order to produce the [module arguments], which are passed to the modules.
> +
> +As you can see, module system evaluation is a cyclic process. This works thanks to Nix's lazy evaluation.

This should be more prominently stated at the top IMO, together with the fact that module evaluation is the process of merging different options, according to some precedence rules.
