From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: init at 4.2.6
Date: Wed, 12 Jul 2023 00:44:24 +0000
Message-ID: <210565.rc1260429585@nixpkgs.nixlore.dev>
In-Reply-To: <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
References: <210565@nixpkgs.nixlore.dev> <210565.patch.eb182be87243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210565#discussion_r1260429585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/poetry.lock b/pkgs/servers/irrd/poetry.lock
> @@ -0,0 +1,1282 @@
> [...]
> +    {file = "redis-3.5.3.tar.gz", hash = "sha256:0e7e0cfca8660dea8b7d5cd8c4f6c5e29e11f31158c0b0ae91a397f00e5a05a2"},
> +]
> +
> +[package.extras]
> +hiredis = ["hiredis (>=0.1.3)"]
> +
> +[[package]]
> +name = "requests"

To only name one package that has security updates which are already included for a good while in nixpkgs https://github.com/psf/requests/releases

This is not following the distributions standards we want to set and fixing this for every package upstream is not possible and not maintainable, hence vendoring is highly discouraged especially of there are better alternatives available.
