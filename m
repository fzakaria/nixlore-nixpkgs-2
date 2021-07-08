From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Thu, 08 Jul 2021 11:09:48 +0000
Message-ID: <129427.rc666096325@nixpkgs.nixlore.dev>
In-Reply-To: <129427.rc666018146@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.rc666018146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r666096325
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/basic-eval.yml b/.github/workflows/basic-eval.yml
> @@ -0,0 +1,20 @@
> [...]
> +  push:
> +    branches:
> +     - master
> +     - release-**
> +jobs:
> +  tests:
> +    runs-on: ubuntu-latest
> +    # we don't limit this action to only NixOS repo since the checks are cheap and useful developer feedback

That's an orthogonal problem? This job only gives you feedback that it will block the channel if merged. So the issue has to be addressed before the PR goes in.
