From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Mon, 01 Apr 2024 15:02:01 +0000
Message-ID: <172098.rc1546421845@nixpkgs.nixlore.dev>
In-Reply-To: <172098.patch.fbad66daa54d@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev> <172098.patch.fbad66daa54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#discussion_r1546421845
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -0,0 +1,24 @@
> [...]
> +permissions: {}
> +
> +jobs:
> +  check:
> +    runs-on: ubuntu-latest
> +    if: github.repository_owner == 'NixOS'
> +    steps:
> +    - uses: actions/checkout@v4

```suggestion
    - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11 # v4.1.1
```
