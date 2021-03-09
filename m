From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Tue, 09 Mar 2021 04:54:25 +0000
Message-ID: <114449.rc589941460@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc589930661@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc589930661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589941460
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/pop.md b/lib/pop.md
> @@ -0,0 +1,433 @@
> [...]
> +"prototype object systems".
> +
> +The developers of Nix's extension mechanisms don't look like they ever intended
> +these mechanisms to be object systems at all; and though they are now aware of
> +how the "equivalence" these mechanisms are to such object systems, they seem
> +to mostly dismiss the fact as a mere curiosity, trivial, irrelevant, or even
> +annoying—a distraction. Instead, I suggest it can be a inspiration, both ways:
> +Nix can learn from past object system designs to improve its modularity.

I agree a RFC would be warranted to mark pop as more than "experimental" and "for use only in gerbil and/or packages whose maintainers have explicitly endorsed that object system".

But I depend on pop heavily and would rather not have to either wait for a pop-only PR or strip it from my code. Actually, pop would probably harder to justify adding if no code uses it yet. So that would make it a catch-22.
