From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [docs] Define backport criteria
Date: Wed, 09 Jun 2021 06:42:48 +0000
Message-ID: <125701.rc648010735@nixpkgs.nixlore.dev>
In-Reply-To: <125701.patch.0a8c8049d9fc@nixpkgs.nixlore.dev>
References: <125701@nixpkgs.nixlore.dev> <125701.patch.0a8c8049d9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125701#discussion_r648010735
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -267,3 +267,13 @@ Other examples of reasons are:
> [...]
> +
> +The stable branch does have some changes which cannot be backported. Most notable are breaking changes. The desire is to have stable users be uninterrupted when updating packages.
> +
> +However, many changes are able to be backported, including:
> +- New Packages / Modules
> +- Security / Patch updates
> +- Version updates which include new functionality (but no breaking changes)
> +- Software which is always meant to be at it's latest. (E.g. `spotify`, `steam`, or `discord`)

```suggestion
- Software which is always meant to be the most up-to-date. (E.g. `spotify`, `steam`, or `discord`)
```
