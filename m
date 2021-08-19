From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CHICKEN docs and updates
Date: Thu, 19 Aug 2021 20:00:09 +0000
Message-ID: <134514.rc692444078@nixpkgs.nixlore.dev>
In-Reply-To: <134514.rc691594779@nixpkgs.nixlore.dev>
References: <134514@nixpkgs.nixlore.dev> <134514.rc691594779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134514#discussion_r692444078
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +## Updating Eggs
> +
> +nixpkgs does not know about all eggs, but includes support for
> +[egg2nix](https://github.com/the-kenny/egg2nix), which can be used to
> +automatically include published eggs.
> +
> +The procedure consists of running the following shell commands:

Versions are pinned. We take an all-or-nothing snapshot of working packages, akin to our Node.js integration. This is probably what we desire, but it does mean that introducing new eggs must happen after we update the existing eggs. I'll add this to the doc, too.
