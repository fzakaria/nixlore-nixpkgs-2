From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Tue, 19 Apr 2022 13:28:49 +0000
Message-ID: <169183.rc853077935@nixpkgs.nixlore.dev>
In-Reply-To: <169183.rc852196181@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev> <169183.rc852196181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#discussion_r853077935
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitLab, nix, subversion }:
> +
> +buildGoModule rec {
> +  pname = "wp4nix";
> +  version = "1.0.0";

I guess we were referencing this version tag https://git.helsinki.tools/helsinki-systems/wp4nix/-/tags
Maybe it would be better to use an unstable version tag?
