From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Sun, 22 Oct 2023 14:48:50 +0000
Message-ID: <240531.rc1367918710@nixpkgs.nixlore.dev>
In-Reply-To: <240531.rc1349926878@nixpkgs.nixlore.dev>
References: <240531@nixpkgs.nixlore.dev> <240531.rc1349926878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240531#discussion_r1367918710
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,14 +1,207 @@
> [...]
> +
> +
> +
> +### Module Evaluation {#module-system-concept-evaluation}
> +
> +
> +
> +Module evaluation is the process of turning a set of modules into option values.

@roberth I'd add a definition of option values here, like `option values, ...`
