From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 24 Jan 2023 22:19:47 +0000
Message-ID: <209304.rc1086001408@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1085907180@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1085907180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1086001408
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/unwrapped.nix b/pkgs/applications/networking/kubo-migrator/unwrapped.nix
> @@ -1,27 +1,17 @@
> [...]
> -    # contain the latest migration fs-repo-11-to-12/v1.0.2
> -    # The fs-repo-migrations code itself is the same between
> -    # the two versions but the migration code, which is built
> -    # into separate binaries, is not.
> -    rev = "fs-repo-11-to-12/v1.0.2";
> -    sha256 = "sha256-CG4utwH+/+Igw+SP3imhl39wijlB53UGtkJG5Mwh+Ik=";
> -  };
> +  src = callPackage ./src.nix { };

What else do you suggest?
