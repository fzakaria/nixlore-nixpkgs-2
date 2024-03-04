From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: document branch-off procedure for maintainers
Date: Mon, 04 Mar 2024 19:31:56 +0000
Message-ID: <138831.rc1511693528@nixpkgs.nixlore.dev>
In-Reply-To: <138831.patch.c5711820ad10@nixpkgs.nixlore.dev>
References: <138831@nixpkgs.nixlore.dev> <138831.patch.c5711820ad10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138831#discussion_r1511693528
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -274,6 +274,42 @@ version in NixOS for every individual package.  To do this you run
> [...]
> +  and delete `pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml`
> +  which is no longer needed.
> +
> +* Make sure `maintainers/scripts/haskell/regenerate-hackage-packages.sh` works correctly.
> +
> +* Make sure the references to the stable release in the documentation are accurate.
> +
> +* Document any steps forgotten here!

Any more ideas by now?
