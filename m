From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Fri, 30 Jun 2023 04:23:42 +0000
Message-ID: <232557.rc1247412110@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1244559289@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1244559289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1247412110
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/README.md b/pkgs/development/python-modules/hikari/README.md
> @@ -0,0 +1,5 @@
> +# python3Packages.hikari
> +## Updating
> +The package build process requires a Git commit hash. This has been semi-automated by a script.
> +
> +Update the revision like normal, then run `./update_git_hash.sh $GIT_TAG`, where `$GIT_TAG` is the version number. This uses `sed` to update the Git hash that is specified at the top of `./default.nix`.

I *think* I did it right. My main concern, however, is that the version number will not be properly bumped.
