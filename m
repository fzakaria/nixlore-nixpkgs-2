From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:02:21 +0000
Message-ID: <144037.rc739888999@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887406@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739888999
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

Why would you remove that comment? This is useful info for the context of versioning this application. I intentionally tried to give a hint for my future self. Or anyone else who is going to update the package.
