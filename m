From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: Add CPython update schedule
Date: Thu, 09 Dec 2021 20:34:56 +0000
Message-ID: <149919.rc766134825@nixpkgs.nixlore.dev>
In-Reply-To: <149919.patch.3709e8aaf2ee@nixpkgs.nixlore.dev>
References: <149919@nixpkgs.nixlore.dev> <149919.patch.3709e8aaf2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149919#discussion_r766134825
X-GitHub-Login: FRidh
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

So with `.11` the latest Python is not the `python3` attribute but in `05` it is? Seems a good idea to me.
