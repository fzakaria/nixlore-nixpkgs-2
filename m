From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htpdate 1.2.2 -> 1.3.1
Date: Mon, 10 Jan 2022 08:29:16 +0000
Message-ID: <153875.rc780972989@nixpkgs.nixlore.dev>
In-Reply-To: <153875.patch.bfe256a8532a@nixpkgs.nixlore.dev>
References: <153875@nixpkgs.nixlore.dev> <153875.patch.bfe256a8532a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153875#discussion_r780972989
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5951,6 +5951,12 @@
> [...]
>      name = "Julien Dehos";
>    };
> +  julienmalka = {
> +    email = "julien.malka@me.com";
> +    github = "JulienMalka";
> +    githubId = 1792886;
> +    name = "Julien Malka";
> +  };

Could you put this [in a separate commit](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) with commit message `maintainers: add julienmalka` in this PR, and put the package update change in another single commit with commit message `htpdate: 1.2.2 -> 1.3.1`?
