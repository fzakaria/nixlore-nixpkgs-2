From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sun, 19 Feb 2023 16:40:52 +0000
Message-ID: <217084.rc1111275785@nixpkgs.nixlore.dev>
In-Reply-To: <217084.patch.8cef35b0fd46@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev> <217084.patch.8cef35b0fd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#discussion_r1111275785
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/convert-to-import-cargo-lock.sh b/maintainers/scripts/convert-to-import-cargo-lock.sh
> @@ -0,0 +1,4 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=. -i bash -p "import ./maintainers/scripts/convert-to-import-cargo-lock" nix-prefetch-git

It could make sense to add a link to this PR here or in the Rust source, IMO
