From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 15:42:20 +0000
Message-ID: <144037.rc743773110@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887406@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743773110
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> +{ lib, stdenv, fetchFromGitHub, runtimeShell, cmake, eigen, sfml, libglvnd }:
> +
> +let
> +  pname = "MarbleMarcher";
> +
> +  # The game doesn’t have any versions in GitHub.
> +  # Just taking a commit from the top of the “master” branch.
> +  version = "git-2019-04-22";

@SuperSandro2000 I renamed version to `unstable-2019-04-22`.
