From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build(deps): bump zeebe-io/backport-action
Date: Sun, 25 Jul 2021 11:56:31 +0000
Message-ID: <131466.rc676134344@nixpkgs.nixlore.dev>
In-Reply-To: <131466.patch.361f7983e654@nixpkgs.nixlore.dev>
References: <131466@nixpkgs.nixlore.dev> <131466.patch.361f7983e654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131466#discussion_r676134344
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -15,7 +15,7 @@ jobs:
>            ref: ${{ github.event.pull_request.head.sha }}
>        - name: Create backport PRs
>          # should be kept in sync with `version`
> -        uses: zeebe-io/backport-action@2b994724142df0774855690db56bc6308fb99ffa
> +        uses: zeebe-io/backport-action@e5d4d7c39c94b65670847d11d259b2f574fa3d30

Hang on. this is wrong
