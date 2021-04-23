From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Fri, 23 Apr 2021 22:46:52 +0000
Message-ID: <120472.rc619530191@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.f9713de024f4@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.f9713de024f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r619530191
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/muscima/default.nix b/pkgs/development/python-modules/muscima/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pytest test/
> +  '';
> +
> +  # The scripts in there don't look like they were meant to be packaged
> +  removeBin = ''
> +    rm -r $out/bin
> +  '';
> +  postPhases = ["removeBin"];

As above.
