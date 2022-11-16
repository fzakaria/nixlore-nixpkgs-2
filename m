From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lint-staged: init at 13.0.3
Date: Wed, 16 Nov 2022 21:18:52 +0000
Message-ID: <201549.rc1024516578@nixpkgs.nixlore.dev>
In-Reply-To: <201549.rc1024506670@nixpkgs.nixlore.dev>
References: <201549@nixpkgs.nixlore.dev> <201549.rc1024506670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549#discussion_r1024516578
X-GitHub-Login: montchr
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

Yeah, `alejandra`, my mistake. I thought `nixpkgs-fmt` would be preferred here but that doesn't seem to quite match your suggestion either so I've applied the fixes manually.
