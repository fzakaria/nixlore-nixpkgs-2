From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: configure 21.11 release
Date: Sun, 21 Nov 2021 23:43:27 +0000
Message-ID: <146944.rc753873153@nixpkgs.nixlore.dev>
In-Reply-To: <146944.rc753872345@nixpkgs.nixlore.dev>
References: <146944@nixpkgs.nixlore.dev> <146944.rc753872345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146944#discussion_r753873153
X-GitHub-Login: mweinelt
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

The hydra job for staging-next-21.05 is currently on a two day cycle, so I think daily is fine, unless people force evals more often than that.
