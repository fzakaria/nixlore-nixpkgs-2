From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: configure 21.11 release
Date: Sun, 21 Nov 2021 23:36:47 +0000
Message-ID: <146944.rc753872345@nixpkgs.nixlore.dev>
In-Reply-To: <146944.patch.9c530f1a20c4@nixpkgs.nixlore.dev>
References: <146944@nixpkgs.nixlore.dev> <146944.patch.9c530f1a20c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146944#discussion_r753872345
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
> @@ -32,6 +32,10 @@ jobs:
>              into: staging-next-21.05
>            - from: staging-next-21.05
>              into: staging-21.05
> +          - from: release-21.11
> +            into: staging-next-21.11
> +          - from: staging-next-21.11
> +            into: staging-21.11

Maybe 6h would be more appropriate until 21.11 has been released? Can imagine that staging and release branch will be higher velocity for a period?
