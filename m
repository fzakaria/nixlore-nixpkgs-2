From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Thu, 09 Jul 2020 02:49:20 +0000
Message-ID: <92676.rc451933618@nixpkgs.nixlore.dev>
In-Reply-To: <92676.rc451846966@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev> <92676.rc451846966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#discussion_r451933618
X-GitHub-Login: blaggacao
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

This is arguable, since in the current version the architecture is supposed to be exposed in the code block. And people who test on different archs would probably know what they do (and how to communicate it)
