From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Mon, 07 Mar 2022 17:48:34 +0000
Message-ID: <162790.rc820952748@nixpkgs.nixlore.dev>
In-Reply-To: <162790.patch.d63249ac27e9@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev> <162790.patch.d63249ac27e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#discussion_r820952748
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -8,8 +8,12 @@ List of open PRs: https://github.com/NixOS/nixpkgs/pulls
>  Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-contributions
>  -->
>  
> -###### Motivation for this change
> +###### Description of this change

Don't the commit messages already describe the change?
At least a motivation for the changes is new information.

I know that a motivation is a bit redundant for stuff like package updates, but for, say, changes to `lib` or `nixos`, the motivation is important for understanding the context and why the author wants to make the changes.
