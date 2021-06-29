From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Tue, 29 Jun 2021 22:04:31 +0000
Message-ID: <128300.rc660994918@nixpkgs.nixlore.dev>
In-Reply-To: <128300.rc659344350@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev> <128300.rc659344350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#discussion_r660994918
X-GitHub-Login: SuperSandro2000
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

> Yes, that might be the case. The question is, does that cause any problems?

I don't think it can cause merge conflicts or any other problems.
