From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 23 Oct 2023 13:22:34 +0000
Message-ID: <237439.rc1368663036@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1367937058@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1367937058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1368663036
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -49,22 +50,25 @@ Now that this is out of the way. To add a package to Nixpkgs:
> [...]
> +
> +3. Create a `package.nix` file in the package directory, containing a Nix expression — a piece of code that describes how to build the package. In this case, it should be a _function_ that is called with the package dependencies as arguments, and returns a build of the package in the Nix store.
>  
>     ```ShellSession
> -   $ emacs pkgs/development/libraries/libfoo/default.nix
> -   $ git add pkgs/development/libraries/libfoo/default.nix
> +   $ emacs pkgs/by-name/so/some-package/package.nix
> +   $ git add pkgs/by-name/so/some-package/package.nix

This is part of the RFC so we can't just change that, and you already started a discussion on this in https://github.com/NixOS/rfcs/pull/140#discussion_r1367936597, let's keep it in one place
