From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 09:32:39 +0000
Message-ID: <160960.rc810595943@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.c01bca038ae0@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.c01bca038ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810595943
X-GitHub-Login: jyooru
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

```suggestion
- Due to upstream FOSS complications `multimc` has been moved to `multimc-bin`, which is a self-updating package that uses official, but unreproducible binaries. PolyMC is a fork that does not have MultiMC's FOSS issues and does not self update. Users with existing installations who want to switch to PolyMC should rename `~/.local/share/multimc` to `~/.local/share/polymc`. The main config file's path has also moved from `~/.local/share/multimc/multimc.cfg` to `~/.local/share/polymc/polymc.cfg`.
```
