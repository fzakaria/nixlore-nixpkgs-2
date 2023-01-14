From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Sat, 14 Jan 2023 11:44:34 +0000
Message-ID: <126674.rc1070254508@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc923877524@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc923877524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r1070254508
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +restrictions of nixpkgs, partially in the name of maintainability:
> +
> +* Only the packages built with the default compiler see extensive testing of the
> +  whole package set. The experience using an older or newer packaged compiler
> +  may be worse.
> +
> +* We aim for a “blessed” package set which only contains one version of each
> +  package.

I have added a TODO for this, since I can't muster the energy to do this right now. I think it'll go away anyways when a Package Set Generation section is added.
