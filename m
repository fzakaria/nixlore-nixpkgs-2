From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 29 Jun 2023 14:42:54 +0000
Message-ID: <240531.rc1246721649@nixpkgs.nixlore.dev>
In-Reply-To: <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.patch.36c433c7ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1246721649
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +### Module Evaluation {#module-system-concept-evaluation}
> +
> +
> +
> +Module evaluation is the process of turning a set of modules into option values.
> +
> +The module system can be seen as an embedded domain specific language (eDSL) for configuration. The defining feature of an eDSL is that they are evaluated by a host language, which in this case is the Nix expression language. So _module evaluation_ is implemented using Nix evaluation, by means of the [`evalModules`] function.

Use the detailed eDSL blurb as the introduction. One can use the short phrase currently in the beginning in a higher-level glossary (once we have on) or wherever we mention the module system in passing and need some emphasis.
