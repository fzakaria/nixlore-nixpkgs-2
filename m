From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black-macchiato: init at 1.3.0
Date: Wed, 02 Sep 2020 22:22:46 +0000
Message-ID: <96976.rc482534454@nixpkgs.nixlore.dev>
In-Reply-To: <96976.patch.df82c7047887@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev> <96976.patch.df82c7047887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976#discussion_r482534454
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4098,6 +4098,12 @@
> [...]
>      name = "Joe Doyle";
>    };
> +  jperras = {
> +    email = "joel@nerderati.com";
> +    github = "jperras";
> +    githubId = 20675;
> +    name = "Joël Perras";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
