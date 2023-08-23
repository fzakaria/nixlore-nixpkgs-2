From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 14:36:29 +0000
Message-ID: <250344.rc1303120545@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1299443711@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1299443711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1303120545
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,49 @@
> [...]
> +
> +## Definition and role of the maintainer
> +
> +The main responsibility of a maintainer is to keep the packages they maintain
> +in a functioning state, and keep up with updates. In order to do that, they
> +are empowered to make decisions over the packages they maintain.
> +
> +By default, we expect committers to wait at least a week before merging

We also need better annotations on the meta attributes for the maintainers to communicate some of these aspects to the other committers. Specifically, maintainers should list the architectures they are willing to maintain. But that's for another PR.
