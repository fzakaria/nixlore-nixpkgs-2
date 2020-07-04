From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale-bot: Make its message more instructive
Date: Sat, 04 Jul 2020 17:49:45 +0000
Message-ID: <92254.rc449792284@nixpkgs.nixlore.dev>
In-Reply-To: <92254.patch.29c538392c00@nixpkgs.nixlore.dev>
References: <92254@nixpkgs.nixlore.dev> <92254.patch.29c538392c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92254#discussion_r449792284
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/stale.yml b/.github/stale.yml
> @@ -10,16 +10,18 @@ exemptLabels:
>  staleLabel: "2.status: stale"
>  # Comment to post when marking an issue as stale. Set to `false` to disable
>  markComment: |
> -  Thank you for your contributions.
> +  Hello, I'm a bot and I thank you in the name of the community for your contributions.
>  
> -  This has been automatically marked as stale because it has had no activity for 180 days.
> +  Nixpkgs is a busy repository, and unfortunately sometimes PRs get left behind for too long. Never the less, we'd like to help committers reach the PRs that are still important. This PR has had no activity for 180 days, and so I marked it as stale, but you can rest assure it will never be closed by a non human.

```suggestion
  Nixpkgs is a busy repository, and unfortunately sometimes PRs get left behind for too long. Nevertheless, we'd like to help committers reach the PRs that are still important. This PR has had no activity for 180 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
```
