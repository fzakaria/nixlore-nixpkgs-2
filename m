From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 04:52:13 +0000
Message-ID: <176464.rc891916302@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891916302
X-GitHub-Login: Ericson2314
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

What is this about? I don't feel good about this.
