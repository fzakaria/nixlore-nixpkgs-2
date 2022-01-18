From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Experiment: CODENOTIFY
Date: Tue, 18 Jan 2022 01:56:41 +0000
Message-ID: <155440.rc786366025@nixpkgs.nixlore.dev>
In-Reply-To: <155440.rc786355032@nixpkgs.nixlore.dev>
References: <155440@nixpkgs.nixlore.dev> <155440.rc786355032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155440#discussion_r786366025
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,19 @@
> +name: Ping maintainers
> +
> +on:
> +  pull_request:
> +    types: [opened, synchronize, ready_for_review]
> +  push:

Posting comments may be a dealbreaker TBH.

Review requests are preferred as they can't be resent, posting/updating comments will notify every time.

IIRC there was another bot before `ofborg` that also posted comments, might be worthwhile checking what happened to it?
