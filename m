From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/reviewing-contributions: Add points about patches
Date: Tue, 27 Jun 2023 14:43:02 +0000
Message-ID: <240136.rc1243872479@nixpkgs.nixlore.dev>
In-Reply-To: <240136.rc1243816121@nixpkgs.nixlore.dev>
References: <240136@nixpkgs.nixlore.dev> <240136.rc1243816121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240136#discussion_r1243872479
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
> @@ -62,6 +62,8 @@ Sample template for a package update review is provided below.
>  - [ ] package build on ARCHITECTURE
>  - [ ] executables tested on ARCHITECTURE
>  - [ ] all depending packages build
> +- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
> +- [ ] patches that are remotely available are fetched with `fetchpatch`

Cool, in that case let's just not mention it explicitly for now?

```suggestion
- [ ] patches that are remotely available are fetched rather than vendored
```
