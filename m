From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Thu, 12 Oct 2023 13:34:19 +0000
Message-ID: <240531.rc1356836869@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1246721649@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1246721649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1356836869
X-GitHub-Login: roberth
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

Not sure if the introduction benefits from defining eDSL. That seems too detailed to me.

I agree that the short definition of evaluation is suitable for a glossary, but that's not actionable now (and doesn't imply that it should be moved away from here either).
