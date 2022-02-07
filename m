From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add jonringer for all backport PRs
Date: Mon, 07 Feb 2022 17:59:34 +0000
Message-ID: <158267.rc800919027@nixpkgs.nixlore.dev>
In-Reply-To: <158267.rc800521438@nixpkgs.nixlore.dev>
References: <158267@nixpkgs.nixlore.dev> <158267.rc800521438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158267#discussion_r800919027
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -7,6 +7,9 @@
>  # For documentation on this file, see https://help.github.com/articles/about-codeowners/
>  # Mentioned users will get code review requests.
>  
> +# Release managers, release branch only
> +/ @jonringer

I think this still covers 99% of PRs. And there's not many which backport changes to the dot directories.

Good to know for future releases though :)
