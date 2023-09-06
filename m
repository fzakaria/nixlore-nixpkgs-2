From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor contrib docs improvements
Date: Wed, 06 Sep 2023 12:23:55 +0000
Message-ID: <253621.rc1317199578@nixpkgs.nixlore.dev>
In-Reply-To: <253621.patch.6d95b1aebba5@nixpkgs.nixlore.dev>
References: <253621@nixpkgs.nixlore.dev> <253621.patch.6d95b1aebba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253621#discussion_r1317199578
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -31,5 +31,5 @@ jobs:
>            pull_description: |-
>              Bot-based backport to `${target_branch}`, triggered by a label in #${pull_number}.
>  
> -            * [ ] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
> +            * [ ] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).

maybe the wording here could actually match the subheader
```
ensure that this backport is [acceptable for release]
```
