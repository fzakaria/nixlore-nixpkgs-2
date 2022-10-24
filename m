From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: Explicitly allow trivial changes by non-authors
Date: Mon, 24 Oct 2022 08:12:48 +0000
Message-ID: <197319.rc1003004763@nixpkgs.nixlore.dev>
In-Reply-To: <197319.rc1002696180@nixpkgs.nixlore.dev>
References: <197319@nixpkgs.nixlore.dev> <197319.rc1002696180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197319#discussion_r1003004763
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
> @@ -302,6 +302,12 @@ Container system, boot system and library changes are some examples of the pull
>  
>  It is possible for community members that have enough knowledge and experience on a special topic to contribute by merging pull requests.
>  
> +In case the PR is stuck waiting for the original author to apply a trivial
> +change (a typo, capitalisation change, etc.) and the author allowed the members

The checkmark already exists in GH with actual enforcement: https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/allowing-changes-to-a-pull-request-branch-created-from-a-fork

I don't think it's a good idea to duplicate it in the pr template.
