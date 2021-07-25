From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build(deps): bump zeebe-io/backport-action
Date: Sun, 25 Jul 2021 12:00:22 +0000
Message-ID: <131466.rc676134803@nixpkgs.nixlore.dev>
In-Reply-To: <131466.patch.361f7983e654@nixpkgs.nixlore.dev>
References: <131466@nixpkgs.nixlore.dev> <131466.patch.361f7983e654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131466#discussion_r676134803
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -15,13 +15,13 @@ jobs:
>            ref: ${{ github.event.pull_request.head.sha }}
>        - name: Create backport PRs
>          # should be kept in sync with `version`
> -        uses: zeebe-io/backport-action@2b994724142df0774855690db56bc6308fb99ffa
> +        uses: zeebe-io/backport-action@0.0.5

```suggestion
        uses: zeebe-io/backport-action@v0.0.5
```
