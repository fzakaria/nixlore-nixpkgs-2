From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lint-staged: init at 13.0.3
Date: Wed, 16 Nov 2022 21:34:11 +0000
Message-ID: <201549.rc1024528020@nixpkgs.nixlore.dev>
In-Reply-To: <201549.rc1024506670@nixpkgs.nixlore.dev>
References: <201549@nixpkgs.nixlore.dev> <201549.rc1024506670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549#discussion_r1024528020
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lint-staged/default.nix b/pkgs/development/tools/misc/lint-staged/default.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:

This is a bit disputed. There is no official formatter or format style yet.

Indeed there is the [RFC 101](https://github.com/NixOS/rfcs/pulls/101) that suggests nixpkgs-fmt, but it didn't reach final status yet.
