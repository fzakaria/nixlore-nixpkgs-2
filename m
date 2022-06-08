From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 15:50:41 +0000
Message-ID: <176464.rc892557924@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891916302@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891916302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r892557924
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-compiler.sh b/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-compiler.sh
> @@ -0,0 +1,9 @@
> +#! @bash@
> +# shellcheck shell=bash
> +
> +# try to check if we're in a nix build
> +if [ -n "${name:-}" ]; then

removed
