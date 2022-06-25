From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 13:16:13 +0000
Message-ID: <178526.rc906680450@nixpkgs.nixlore.dev>
In-Reply-To: <178526.rc906679885@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.rc906679885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906680450
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/regpg/default.nix b/pkgs/tools/security/regpg/default.nix
> @@ -0,0 +1,56 @@
> +{ lib
> +, stdenv
> +, fetchgit
> +, git
> +, perl
> +, perlTextMarkdown

or prefer to build a custom perl env with `perl.withPackages`, which probably be even better.
