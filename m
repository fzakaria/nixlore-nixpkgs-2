From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-signald: init at 0.11.0
Date: Fri, 29 Jul 2022 19:43:29 +0000
Message-ID: <183590.rc933570891@nixpkgs.nixlore.dev>
In-Reply-To: <183590.rc933496535@nixpkgs.nixlore.dev>
References: <183590@nixpkgs.nixlore.dev> <183590.rc933496535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183590#discussion_r933570891
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5312,12 +5297,33 @@
> [...]
>      name = "Hugo Tavares Reis";
>    };
> +  hufman = {
> +    email = "hufman@gmail.com";
> +    github = "hufman";
> +    githubId = 1592375;
> +    name = "Walter Huf";
> +  };

You shouldn't _refactor_ this file, but rather just try to "sort" your entry upon adding it. Given the fact that a lot of people could have open PRs that modify this file, keeping your changes small will make it easier to resolve and avoid merge conflicts. It's the same reason why `all-packages.nix` is in a messy state: I bet no one likes that, but there's not much that could be done that will not break the _GitHub flow_.
