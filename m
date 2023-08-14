From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 09:42:15 +0000
Message-ID: <245243.rc1293239471@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293025523@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293025523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293239471
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -0,0 +1,114 @@
> [...]
> +## Reviewing contributions
> +
> +### Individual maintainer list
> +
> +When adding users to [`maintainer-list.nix`](./maintainer-list.nix), the following
> +checks should be performed:
> +
> +- If the user has specified a GPG key, verify that the commit is

Good point for a follow-up PR. AFAIK the maintainers-list.nix schema doesn´t support it and would have to be extended as well.
