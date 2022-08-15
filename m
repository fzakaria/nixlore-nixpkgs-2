From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 14:38:03 +0000
Message-ID: <177272.rc945815060@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc945795495@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc945795495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945815060
X-GitHub-Login: piegamesde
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

I am with you, however I mostly copied the wording over from `pkgs/stdenv/generic/check-meta.nix` messages and changed no more than necessary. So I suggest fixing all of them at once, to remain consistent
