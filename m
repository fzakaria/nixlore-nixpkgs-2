From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `testers`: docs and move
Date: Fri, 06 May 2022 18:32:17 +0000
Message-ID: <171647.rc867080456@nixpkgs.nixlore.dev>
In-Reply-To: <171647.patch.e8ffb6a72708@nixpkgs.nixlore.dev>
References: <171647@nixpkgs.nixlore.dev> <171647.patch.e8ffb6a72708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171647#discussion_r867080456
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/testers.chapter.md b/doc/builders/testers.chapter.md
> @@ -80,3 +80,49 @@ tests.fetchgit = invalidateFetcherByDrvHash fetchgit {
> [...]
> +
> +### Result
> +
> +A derivation that runs the VM test.
> +
> +Notable attributes:
> +
> + * `nodes`: the evaluated NixOS configurations. Useful for debugging and exploring the configuration.

Note that in https://github.com/NixOS/nixpkgs/pull/164660 I changed `nodes` from being a function that takes a qemu package to that function applied to `pkgs.qemu_test`. I didn't give it much thought back then, and I don't know what we actually want to expose here.
