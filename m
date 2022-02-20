From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 20:23:36 +0000
Message-ID: <160960.rc810679580@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810595943@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810595943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810679580
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -162,6 +164,11 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `idris2` now requires `--package` when using packages `contrib` and `network`, while previously these idris2 packages were automatically loaded.
>  
> +- `multimc` has been replaced with `multimc-bin`, which is a self-updating
> +  package that uses official binaries from upstream. Users with existing
> +  installations need not take any steps, as the new package stores data in the
> +  same locations as the previous one.
> +

I think "upstream FOSS complications" seems a little vague. There should probably be some reasoning stated, but I'm not sure exactly what to say that would be appropriate for a changelog.
