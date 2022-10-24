From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: Explicitly allow trivial changes by non-authors
Date: Mon, 24 Oct 2022 01:52:29 +0000
Message-ID: <197319.rc1002820783@nixpkgs.nixlore.dev>
In-Reply-To: <197319.rc1002696180@nixpkgs.nixlore.dev>
References: <197319@nixpkgs.nixlore.dev> <197319.rc1002696180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197319#discussion_r1002820783
X-GitHub-Login: winterqt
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

> Maybe this should also become a checkmark in the PR template?

How would this look/why would it fit there? The checklist is for guidelines/tests that were run, I don't really see how it fits there.

> Also, does this apply to non-members to recreate the PR under their own name, keep the original commits and make the changes in the recreated PR?

I feel like this may be a separate issue to discuss, since pushing a fix to an existing PR than closing that PR and replacing it with the same changes + a trivial fix, IMO. Not sure, though.
