From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/stale.yml: fix formatting
Date: Mon, 01 Jun 2020 04:35:25 +0000
Message-ID: <89284.rc433037378@nixpkgs.nixlore.dev>
In-Reply-To: <89284.patch.c516c31d168a@nixpkgs.nixlore.dev>
References: <89284@nixpkgs.nixlore.dev> <89284.patch.c516c31d168a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89284#discussion_r433037378
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/stale.yml b/.github/stale.yml
> @@ -12,22 +12,16 @@ staleLabel: "2.status: stale"
>  markComment: >

I think changing this should fix it?

```suggestion
markComment: |
```
