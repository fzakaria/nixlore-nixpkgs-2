From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add nitsky
Date: Sat, 03 Jul 2021 00:23:20 +0000
Message-ID: <129030.rc663291591@nixpkgs.nixlore.dev>
In-Reply-To: <129030.patch.7f06c37f79e3@nixpkgs.nixlore.dev>
References: <129030@nixpkgs.nixlore.dev> <129030.patch.7f06c37f79e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129030#discussion_r663291591
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11980,4 +11980,10 @@
> [...]
>      githubId = 311580;
>    };
> +  nitsky = {
> +    name = "nitsky";
> +    email = "492793+nitsky@users.noreply.github.com";
> +    github = "nitsky";
> +    githubId = 492793;
> +  };

We try to keep this file alphabetically sorted - mind putting this in the middle?

Also, traditionally this would just go in a separate commit in the same PR where you added the package (i.e. as the first commit in PR #128889) rather than as a separate PR. But since this PR is here, it's probably fine.
