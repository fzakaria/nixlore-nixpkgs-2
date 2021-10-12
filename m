From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] damon: init at unstable-2021-10-12
Date: Tue, 12 Oct 2021 18:14:42 +0000
Message-ID: <141384.rc727382346@nixpkgs.nixlore.dev>
In-Reply-To: <141384.rc727377273@nixpkgs.nixlore.dev>
References: <141384@nixpkgs.nixlore.dev> <141384.rc727377273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141384#discussion_r727382346
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/damon/default.nix b/pkgs/tools/admin/damon/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "damon";
> +  version = "unstable-2021-10-12";

oops, yea, i read that, then wrote todays date anyway.
