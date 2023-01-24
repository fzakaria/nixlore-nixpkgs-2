From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 24 Jan 2023 20:50:49 +0000
Message-ID: <209304.rc1085907180@nixpkgs.nixlore.dev>
In-Reply-To: <209304.patch.9c8786082708@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.patch.9c8786082708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1085907180
X-GitHub-Login: milahu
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

why so complicated?
