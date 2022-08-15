From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 14:46:39 +0000
Message-ID: <177272.rc945825141@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc945795495@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc945795495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945825141
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,42 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +
> +There are several ways to tweak how Nix handles a package which has some warnings.
> +
> +-   To temporarily allow ignore all warnings, you can use an environment variable for a single invocation of the nix tools:
> +
> +    ```ShellSession
> +    $ export NIXPKGS_IGNORE_WARNINGS=1
> +    ```

In turn, I am with you that you probably don't want to touch unrelated parts, but there is a dilemma: proliferating errors (or confusion, as in this case) in documentation creates more work (and therefore a higher barrier to contributing) for whoever wants to fix this. I know this kind of review comment is super annoying because it tries to pry open your PR's scope. In this case I didn't know, but would still kindly ask you to consider. In my experience, as the manual is so massive, there is usually just one rare chance to iron out kinks like these: drive-by style, while there is some attention to the issue.
