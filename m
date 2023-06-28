From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 28 Jun 2023 21:37:48 +0000
Message-ID: <240329.rc1245796755@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1245172556@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1245172556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1245796755
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub, poetry2nix, lib }:
> +poetry2nix.mkPoetryApplication rec {

They go individually into `pkgs/development/python-modules/` and are referenced from `pkgs/top-level/python-modules.nix`.

1. Yes, one commit per attribute
2. Bug the upstream to add one, otherwise it would need to be marked unfree
