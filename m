From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: Add CPython update schedule
Date: Thu, 09 Dec 2021 20:46:28 +0000
Message-ID: <149919.rc766141791@nixpkgs.nixlore.dev>
In-Reply-To: <149919.rc766134825@nixpkgs.nixlore.dev>
References: <149919@nixpkgs.nixlore.dev> <149919.rc766134825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149919#discussion_r766141791
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1632,3 +1632,25 @@ would be:
> [...]
> +New CPython interpreters are released in October. Generally, it takes some
> +time for the majority of active python projects to support the latest stable
> +interpreter. To help ease the migration for Nixpkgs users
> +between python interpreters the schedule below will be used:
> +
> +| When | Event |
> +| --- | --- |
> +| After YY.11 Release | Bump CPython package set window. The latest and previous latest stable should now be built. |

Yep, that's the idea. The `after` wording is to allow for some additional time if there's some fundamental issues which exist in the community.
