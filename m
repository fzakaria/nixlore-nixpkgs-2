From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale-bot: Make its message more instructive
Date: Sat, 04 Jul 2020 20:07:28 +0000
Message-ID: <92254.rc449801833@nixpkgs.nixlore.dev>
In-Reply-To: <92254.rc449801537@nixpkgs.nixlore.dev>
References: <92254@nixpkgs.nixlore.dev> <92254.rc449801537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92254#discussion_r449801833
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/stale.yml b/.github/stale.yml
> @@ -9,17 +9,33 @@ exemptLabels:
> [...]
> +
> +issues:
> +  markComment: |
> +    Hello, I'm a bot and I thank you in the name of the community for opening this issue.
> +
> +    To help our human contributors focus on the most-relevant reports, I check up on old issues to see if they're still relevant. This issue has had no activity for 180 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
> +
> +    The community will appreciate your effort, if you'd recheck the issue, and hopefully close it if you see it is no longer valid.

@ryantm I like the usage of the word "effort" because sometimes it can be quiet an effort to set up the environment or whatever needed to reproduce an issue. So I'm pushing:

The community would appreciate your effort, if you'd check if the issue is still valid, and if it isn't, close it.
