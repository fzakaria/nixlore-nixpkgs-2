From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: use recursive FOD to make nix unpack bootstrap sources
Date: Mon, 03 Jul 2023 03:19:04 +0000
Message-ID: <241001.rc1250112577@nixpkgs.nixlore.dev>
In-Reply-To: <241001.rc1249155057@nixpkgs.nixlore.dev>
References: <241001@nixpkgs.nixlore.dev> <241001.rc1249155057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241001#discussion_r1250112577
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
> @@ -85,22 +85,13 @@ rec {
> [...]
>        # using the following command:
>        #
>        #   nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources
>        #
> -      # Or, if you prefer, you can create this file using only `git`,
> -      # `nix`, and `xz`.  For the commands needed in order to do this,
> -      # see `make-bootstrap-sources.nix`.
> -      #

That's what I'm going to try to figure out.
