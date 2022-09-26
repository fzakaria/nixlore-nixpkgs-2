From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport-action: 0.0.5 -> 0.0.8
Date: Mon, 26 Sep 2022 02:03:38 +0000
Message-ID: <192981.rc979507504@nixpkgs.nixlore.dev>
In-Reply-To: <192981.patch.6f3ce7a6209a@nixpkgs.nixlore.dev>
References: <192981@nixpkgs.nixlore.dev> <192981.patch.6f3ce7a6209a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192981#discussion_r979507504
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -27,13 +27,11 @@ jobs:
>            ref: ${{ github.event.pull_request.head.sha }}
>        - name: Create backport PRs
>          # should be kept in sync with `version`

```suggestion
```
