From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Sun, 27 Jun 2021 16:31:44 +0000
Message-ID: <128300.rc659346009@nixpkgs.nixlore.dev>
In-Reply-To: <128300.rc659344350@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev> <128300.rc659344350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#discussion_r659346009
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge.yml b/.github/workflows/periodic-merge.yml
> @@ -0,0 +1,49 @@
> [...]
> +            into: staging-21.05-next
> +          - from: staging-21.05-next
> +            into: staging-21.05
> +          - from: master
> +            into: haskell-updates
> +    name: ${{ matrix.pairs.from }} → ${{ matrix.pairs.into }}
> +    steps:
> +      - uses: actions/checkout@v2

Also just for the record, as is, I think this are 5 checkouts …
