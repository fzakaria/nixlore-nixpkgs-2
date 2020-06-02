From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/stale.yml: fix formatting
Date: Tue, 02 Jun 2020 03:44:58 +0000
Message-ID: <89284.rc433603777@nixpkgs.nixlore.dev>
In-Reply-To: <89284.patch.c516c31d168a@nixpkgs.nixlore.dev>
References: <89284@nixpkgs.nixlore.dev> <89284.patch.c516c31d168a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89284#discussion_r433603777
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/stale.yml b/.github/stale.yml
> @@ -9,25 +9,17 @@ exemptLabels:
> [...]
>  # Comment to post when marking an issue as stale. Set to `false` to disable
> -markComment: >
> +markComment: |
>    Thank you for your contributions.
>  
> -  This has been automatically marked as stale because it has had no
> -  activity for 180 days.
> +  This has been automatically marked as stale because it has had no  activity for 180 days.

```suggestion
  This has been automatically marked as stale because it has had no activity for 180 days.
```
