From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Tue, 28 Feb 2023 19:26:21 +0000
Message-ID: <218308.rc1120666405@nixpkgs.nixlore.dev>
In-Reply-To: <218308.rc1120659399@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.rc1120659399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1120666405
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-maintainers-sorted.yaml b/.github/workflows/check-maintainers-sorted.yaml
> @@ -0,0 +1,31 @@
> +name: "Check that maintainer list is sorted"
> +
> +on:
> +  pull_request_target:
> +    branches:
> +      - master
> +    paths:
> +      - 'maintainers/maintainer-list.nix'

single quotes in these items seems to be the preferred quoting in workflows. the items you noted all use single quotes in every other workflow we checked
