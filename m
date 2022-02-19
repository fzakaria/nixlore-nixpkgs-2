From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grcov: init at 0.8.7
Date: Sat, 19 Feb 2022 11:31:41 +0000
Message-ID: <160834.rc810480584@nixpkgs.nixlore.dev>
In-Reply-To: <160834.patch.9bd4ed39357f@nixpkgs.nixlore.dev>
References: <160834@nixpkgs.nixlore.dev> <160834.patch.9bd4ed39357f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160834#discussion_r810480584
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2975,6 +2975,12 @@
>      githubId = 8404455;
>      name = "Diego Lelis";
>    };
> +  DieracDelta = {

Put your credentials in a separate commit, with a message `maintainers: add DieracDelta`.

If you need some advice on how to do it, read this tutorials:

https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits
https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History
