From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/reviewing-contributions: Add points about patches
Date: Tue, 27 Jun 2023 16:33:23 +0000
Message-ID: <240136.rc1244038671@nixpkgs.nixlore.dev>
In-Reply-To: <240136.patch.a0a4354a13f7@nixpkgs.nixlore.dev>
References: <240136@nixpkgs.nixlore.dev> <240136.patch.a0a4354a13f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240136#discussion_r1244038671
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
> @@ -105,6 +107,7 @@ Sample template for a new package review is provided below.
>  - [ ] source is fetched using the appropriate function
>  - [ ] the list of `phases` is not overridden
>  - [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
> +- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
>  - [ ] patches that are remotely available are fetched with `fetchpatch`

```suggestion
- [ ] patches that are remotely available are fetched rather than vendored
```
