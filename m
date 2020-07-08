From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Wed, 08 Jul 2020 21:54:57 +0000
Message-ID: <92676.rc451846966@nixpkgs.nixlore.dev>
In-Reply-To: <92676.patch.5bf4838d5fb8@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev> <92676.patch.5bf4838d5fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#discussion_r451846966
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE/module_update.md b/.github/PULL_REQUEST_TEMPLATE/module_update.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +
> +##### General review
> +
> +- [ ] changes are backward compatible
> +- [ ] removed options are declared with `mkRemovedOptionModule`
> +- [ ] changes that are not backward compatible are documented in release notes
> +- [ ] module tests succeed on ARCHITECTURE

I'm not sure whether it's clear enough that `ARCHITECTURE` is supposed to be a placeholder. Also, I'm not sure whether that's necessary on a module update.
