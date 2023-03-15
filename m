From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Wed, 15 Mar 2023 08:19:51 +0000
Message-ID: <218308.rc1136680681@nixpkgs.nixlore.dev>
In-Reply-To: <218308.rc1136680315@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.rc1136680315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1136680681
X-GitHub-Login: Mic92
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

we can test this for all pull requests.
