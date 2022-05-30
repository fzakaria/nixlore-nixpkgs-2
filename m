From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-pages: init at 2.1.11
Date: Mon, 30 May 2022 12:22:24 +0000
Message-ID: <174985.rc884773775@nixpkgs.nixlore.dev>
In-Reply-To: <174985.patch.631fb48f8154@nixpkgs.nixlore.dev>
References: <174985@nixpkgs.nixlore.dev> <174985.patch.631fb48f8154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174985#discussion_r884773775
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14671,4 +14671,10 @@
> [...]
>      githubId = 105843013;
>    };
> +  jali-clarke = {
> +    email = "jinnah.ali-clarke@outlook.com";
> +    name = "Jinnah Ali-Clarke";
> +    github = "jali-clarke";
> +    githubId = 17733984;
> +  };

Sorry for making this a bit more complicated but according to guidelines adding of new maintainer should be done in separate commit. This means that this PR should contain 2 commits.

- add jali-clarke to maintainers list
- elmPackages.elm-pages: init at 2.1.11
