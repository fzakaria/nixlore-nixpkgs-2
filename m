From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: pending-{set,clear}
Date: Sun, 23 Aug 2020 06:27:11 +0000
Message-ID: <96056.rc475177698@nixpkgs.nixlore.dev>
In-Reply-To: <96056.patch.63f2a6dfdf74@nixpkgs.nixlore.dev>
References: <96056@nixpkgs.nixlore.dev> <96056.patch.63f2a6dfdf74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96056#discussion_r475177698
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pending-set.yml b/.github/workflows/pending-set.yml
> @@ -0,0 +1,29 @@
> +name: "set pending status"
> +
> +on:
> +  pull_request_target:

> https://docs.github.com/en/actions/reference/events-that-trigger-workflows#pull_request_target
>
> This event is similar to `pull_request`, except that it runs in the context of the base repository of the pull request, rather than in the merge commit. This means that you can more safely make your secrets available to the workflows triggered by the pull request, because only workflows defined in the commit on the base repository are run.
