From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: add a section about including patches
Date: Wed, 02 Aug 2023 12:46:23 +0000
Message-ID: <246766.rc1281854247@nixpkgs.nixlore.dev>
In-Reply-To: <246766.patch.02e714e5f8d2@nixpkgs.nixlore.dev>
References: <246766@nixpkgs.nixlore.dev> <246766.patch.02e714e5f8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246766#discussion_r1281854247
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -61,6 +61,51 @@ Pull requests should not be squash merged in order to keep complete commit messa
> [...]
> +
> +As part of our ongoing efforts to ensure the clarity, maintainability, and
> +quality of our source code, we've implemented a policy that requires all
> +contributors to provide explanatory comments with every patch submission.
> +
> +This means that each time you add a patch to the source code, it is mandatory to
> +accompany it with a comment that clearly outlines its purpose, regardless of its
> +filename.

Also regardless of the description inside the patch itself?
When appropriate, I usually do `git format-patch` for patches that are only relevant for nixpkgs as well and then I add a descriptive commit message there as I do it with all other commits %)
