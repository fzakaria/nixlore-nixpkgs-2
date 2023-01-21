From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Sat, 21 Jan 2023 15:05:22 +0000
Message-ID: <211901.rc1083299471@nixpkgs.nixlore.dev>
In-Reply-To: <211901.patch.af8572bca2f6@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev> <211901.patch.af8572bca2f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#discussion_r1083299471
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
> @@ -1,27 +1,32 @@
> [...]
>  , buildPythonPackage
> -, fetchPypi
> -, fetchFromGitHub
> -, poetry-core
> -, pythonRelaxDepsHook
>  , docstring-to-markdown
> +, fetchFromGitHub
> +, fetchPypi

non-blocking nit: looks like `fetchPypi` was replaced with `fetchFromGithub` at some point and isn't used anymore.
