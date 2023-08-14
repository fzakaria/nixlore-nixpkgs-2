From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 03:07:20 +0000
Message-ID: <245243.rc1292930631@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.553daaed7323@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.553daaed7323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1292930631
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,12 +1,115 @@
> [...]
> +
> +#### Roles
> +
> +If you want to link to a man page, you can use `` {manpage}`nix.conf(5)` ``. The references will turn into links when a mapping exists in [`doc/manpage-urls.json`](./manpage-urls.json).
> +
> +A few markups for other kinds of literals are also available:
> +
> +- `` {command}`rm -rfi` ``

Unfortunately I had to remove the "which is rendered as" parts because GitHub's markdown doesn't support all of the syntax, here is before: https://nixos.org/manual/nixpkgs/stable/#chap-contributing. That's unfortunate but oh well, it's not a big problem in the grand scheme of things :)
