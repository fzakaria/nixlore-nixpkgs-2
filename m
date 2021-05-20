From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_12: init
Date: Thu, 20 May 2021 08:14:28 +0000
Message-ID: <123774.c844846854@nixpkgs.nixlore.dev>
In-Reply-To: <123774@nixpkgs.nixlore.dev>
References: <123774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123774#issuecomment-844846854
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Elixir versions within Nixpkgs**
I'm unsure about your proposal. It probably would be better to stick to the Elixir Compatibility and Deprecation policy:
→ [hexdocs.pm/elixir/compatibility-and-deprecations.html](https://hexdocs.pm/elixir/compatibility-and-deprecations.html)

I mean I could get to the point where I still want to upgrade NixOS for security reasons but do not touch my excellent running Elixir application. But I personally would probably update my application anyway - as it always gave no trouble.

If we change it, we should also update the comment:
https://github.com/NixOS/nixpkgs/blob/c03bb4d8126bd36b0a7bdd4454f3687068ab0492/pkgs/development/beam-modules/default.nix#L72-L73

**Default Elixir version within Nixpkgs**
Regarding this I have a different point of view. I would always make the latest version the default one immediately.
As I'm in the opinion that things that might break should anyway always only pin a fixed version.

Things that are allowed to break and use the default version (the latest),
would know in this case 3 months earlier that something will break.

But I know in the world of Nixpkgs this probably makes more trouble to the maintainers
as it would improve the world faster...
