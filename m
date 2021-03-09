From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Tue, 09 Mar 2021 04:27:42 +0000
Message-ID: <114449.rc589932029@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.97d330dafb39@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.97d330dafb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589932029
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/pop.md b/lib/pop.md
> @@ -0,0 +1,433 @@
> [...]
> +using `A+C` and `B+C`, since whichever is specified first will pull a redundant
> +copy of `C` that will undo the other one's overrides.
> +Omitting `C`, on the other hand, forces every user of either `A` or `B`
> +to track not just the prototypes they directly want to use, but also
> +all their transitive dependencies, so as to manually compute and use
> +the precedence list, and maintain it as the code evolves.
> +This is a modularity disaster that prevents programmers from abstracting
> +over the details of which prototype requires what other prototype when used.

Related: shared flake overrides https://github.com/NixOS/nix/pull/4004
