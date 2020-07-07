From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Tue, 07 Jul 2020 16:48:15 +0000
Message-ID: <92385.rc451004682@nixpkgs.nixlore.dev>
In-Reply-To: <92385.patch.d003fd9ba913@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev> <92385.patch.d003fd9ba913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#discussion_r451004682
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9031,4 +9031,10 @@
> [...]
>      githubId = 1423601;
>    };
> +  tfmoraes = {
> +    name = "Thiago Franco de Moraes";
> +    email = "351108+tfmoraes@users.noreply.github.com";
> +    github = "tfmoraes";
> +    githubId = 351108;
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
