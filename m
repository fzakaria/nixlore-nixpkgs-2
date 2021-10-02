From: "naveensrinivasan" <naveensrinivasan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin actions to a full length commit SHA
Date: Sat, 02 Oct 2021 18:44:34 +0000
Message-ID: <140301.rc720714321@nixpkgs.nixlore.dev>
In-Reply-To: <140301.rc720713227@nixpkgs.nixlore.dev>
References: <140301@nixpkgs.nixlore.dev> <140301.rc720713227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140301#discussion_r720714321
X-GitHub-Login: naveensrinivasan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -1,21 +1,23 @@
> [...]
> -      - uses: actions/checkout@v2
> +      - uses: actions/checkout@5a4ac9002d0be2fb38bd78e4b4dbde5606d7042f # pin@v2
>          with:
>            # required to find all branches
>            fetch-depth: 0
>            ref: ${{ github.event.pull_request.head.sha }}
>        - name: Create backport PRs
>          # should be kept in sync with `version`

Which one needs to be updated?
