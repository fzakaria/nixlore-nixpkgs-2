From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/labels.yml: label PRs
Date: Mon, 15 Feb 2021 03:10:58 +0000
Message-ID: <113077.rc575921169@nixpkgs.nixlore.dev>
In-Reply-To: <113077.patch.2ec40a83807f@nixpkgs.nixlore.dev>
References: <113077@nixpkgs.nixlore.dev> <113077.patch.2ec40a83807f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113077#discussion_r575921169
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -0,0 +1,14 @@
> +name: "Label PR"
> +
> +on:
> +  pull_request_target:

should we use just `pull_request`? https://securitylab.github.com/research/github-actions-preventing-pwn-requests actions/labels changed to `pull_request_target` to allow forked PRs also receive these labels, which doesn't seem the case for nixpkgs https://github.com/actions/labeler/issues/121#issuecomment-768239617
