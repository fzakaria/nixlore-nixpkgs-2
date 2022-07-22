From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make sure all the device nodes are created in stage1
Date: Fri, 22 Jul 2022 07:14:26 +0000
Message-ID: <182436.rc927359424@nixpkgs.nixlore.dev>
In-Reply-To: <182436.patch.c9183d373857@nixpkgs.nixlore.dev>
References: <182436@nixpkgs.nixlore.dev> <182436.patch.c9183d373857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182436#discussion_r927359424
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -149,7 +149,8 @@ stdenv.mkDerivation {
>  
>    # On major changes, or when otherwise required, you *must* reformat the patches,
>    # `git am path/to/00*.patch` them into a systemd worktree, rebase to the more recent
> -  # systemd version, and export the patches again via `git -c format.signoff=false format-patch v${version}`.
> +  # systemd version, and export the patches again via
> +  # `git -c format.signoff=false format-patch v${version} --no-numbered --zero-commit --no-signature`.

:heart:
