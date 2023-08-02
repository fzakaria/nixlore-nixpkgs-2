From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: add a section about including patches
Date: Wed, 02 Aug 2023 11:52:56 +0000
Message-ID: <246766.rc1281796858@nixpkgs.nixlore.dev>
In-Reply-To: <246766.patch.02e714e5f8d2@nixpkgs.nixlore.dev>
References: <246766@nixpkgs.nixlore.dev> <246766.patch.02e714e5f8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246766#discussion_r1281796858
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -61,6 +61,49 @@ Pull requests should not be squash merged in order to keep complete commit messa
> [...]
> +the original software's repository, which has the potential to benefit the
> +broader user community.
> +
> +For out-of-tree patches fetched using `fetchpatch`, avoid linking to GitHub pull
> +requests, as these are mutable and can change with each new commit or
> +force-push. Instead, use direct links to specific commit patches such as
> +https://github.com/owner/repo/commit/sha.patch. This ensures that the reference
> +to your patch remains constant and accurate.

I agree this ensure the reference remains constant, but we loose the context of the PR. A compromise is
https://github.com/owner/repo/pull/number/commits/sha.patch, which gets redirected to the version you propose

eg. https://github.com/NixOS/nixpkgs/pull/246766/commits/df63f56f9fd24a85382c242e72001d037df82bab.patch
