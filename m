From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: add a section about including patches
Date: Sun, 27 Aug 2023 22:10:57 +0000
Message-ID: <246766.rc1306730231@nixpkgs.nixlore.dev>
In-Reply-To: <246766.patch.02e714e5f8d2@nixpkgs.nixlore.dev>
References: <246766@nixpkgs.nixlore.dev> <246766.patch.02e714e5f8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246766#discussion_r1306730231
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -61,6 +61,51 @@ Pull requests should not be squash merged in order to keep complete commit messa
> [...]
> +upstream whenever possible. This practice means submitting the patches against
> +the original software's repository, which has the potential to benefit the
> +broader user community.
> +
> +For out-of-tree patches fetched using `fetchpatch`, avoid linking to GitHub pull
> +requests, as these are mutable and can change with each new commit or
> +force-push. Instead, use direct links to specific commit patches such as
> +`https://github.com/owner/repo/pull/number/commits/sha.patch`. This ensures that

this link pattern also breaks when some one force pushes to the pr so the commit hash changes or if a commit gets dropped from a pr/moved in to another one.
