From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirstalk: init at 1.3.3
Date: Wed, 28 Sep 2022 22:22:44 +0000
Message-ID: <193308.rc982908656@nixpkgs.nixlore.dev>
In-Reply-To: <193308.patch.8c0453705721@nixpkgs.nixlore.dev>
References: <193308@nixpkgs.nixlore.dev> <193308.patch.8c0453705721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193308#discussion_r982908656
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dirstalk/default.nix b/pkgs/tools/security/dirstalk/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {

[These](https://github.com/stefanoj3/dirstalk/blob/master/.goreleaser.yml#L24) ldflags are missing. Also, adding `-s` and `-w` would also be preferred.
