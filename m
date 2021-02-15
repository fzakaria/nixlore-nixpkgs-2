From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/labels.yml: label PRs
Date: Mon, 15 Feb 2021 03:18:50 +0000
Message-ID: <113077.rc575922697@nixpkgs.nixlore.dev>
In-Reply-To: <113077.rc575921169@nixpkgs.nixlore.dev>
References: <113077@nixpkgs.nixlore.dev> <113077.rc575921169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113077#discussion_r575922697
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -0,0 +1,14 @@
> +name: "Label PR"
> +
> +on:
> +  pull_request_target:

> changed to `pull_request_target` to allow forked PRs also receive these labels

We want PRs from forks to be labeled?

`pull_request` would work for `NixOS:branch1 -> NixOS:master` but we need `pull_request_target` for `zowoq:branch1 -> NixOS:master`.
