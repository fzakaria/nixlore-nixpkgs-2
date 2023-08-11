From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Fri, 11 Aug 2023 19:30:14 +0000
Message-ID: <245623.rc1291709941@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283552502@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283552502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1291709941
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,85 @@
> [...]
> +
> +```
> +└─ a/
> +   └─ b/
> +      └─ default.nix
> +```
> +
> +In `a/b/default.nix`, let's specify that all files under directory `a` should get added to the store, with `a/b` being the root of the store path.

See https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1291709450
