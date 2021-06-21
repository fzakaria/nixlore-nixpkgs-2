From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: explain bulk package set updates
Date: Mon, 21 Jun 2021 08:18:00 +0000
Message-ID: <127427.rc655169132@nixpkgs.nixlore.dev>
In-Reply-To: <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
References: <127427@nixpkgs.nixlore.dev> <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127427#discussion_r655169132
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1602,3 +1602,29 @@ The following rules are desired to be respected:
> [...]
> +`./maintainers/scripts/update-python-libraries` with this repository.
> +
> +It can quickly update minor or major versions for all packages selected
> +and create update commits, and supports the `fetchPypi`, `fetchUrl` and
> +`fetchFromGitHub` fetchers.
> +
> +These bulk updates take place in the `python-unstable` branch which should
> +normally be merged into `staging-next` after a stabilization period.

staging would be more ideal. Staging-next was chosen this time around, just because a staging-next was started a few days prior
