From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 12 Jun 2023 22:47:32 +0000
Message-ID: <237439.rc1227315221@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1227315221
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/quick-start.chapter.md b/doc/contributing/quick-start.chapter.md
> @@ -50,28 +53,20 @@ To add a package to Nixpkgs:
> [...]
> -   $ emacs pkgs/top-level/all-packages.nix
> -   ```
> -
> -   The attributes in that file are sorted by category (like “Development / Libraries”) that more-or-less correspond to the directory structure of Nixpkgs, and then by attribute name.
> +   To read more about the Nix language, see [Nix language basics](https://nix.dev/tutorials/first-steps/nix-language).
>  
> -5. To test whether the package builds, run the following command from the root of the nixpkgs source tree:
> +4. To test whether the package builds, run the following command from the root of the nixpkgs source tree:

I've learned that you can always use `1.` in markdown and it will count correctly for you in the html. Looks a bit weird in code review, but reduces diff noise.
