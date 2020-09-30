From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add auto label merge conflicts
Date: Wed, 30 Sep 2020 01:19:29 +0000
Message-ID: <99064.rc497191233@nixpkgs.nixlore.dev>
In-Reply-To: <99064.patch.8d8c51d176b6@nixpkgs.nixlore.dev>
References: <99064@nixpkgs.nixlore.dev> <99064.patch.8d8c51d176b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064#discussion_r497191233
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/auto-label-merge-conflicts.yml b/.github/workflows/auto-label-merge-conflicts.yml
> @@ -0,0 +1,13 @@
> +on:
> +  schedule:
> +    # daily
> +    - cron:  '0 0 * * * *'

Too many fields.
```suggestion
    - cron:  '0 0 * * *'
```
