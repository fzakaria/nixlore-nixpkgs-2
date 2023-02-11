From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 21:46:35 +0000
Message-ID: <215551.rc1103701274@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1103678691@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1103678691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103701274
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    makeWrapper
> +    meson
> +    ninja
> +    pkg-config
> +    cmake
> +    openssl
> +    qemu-utils
> +    asciidoc

I think sorting helps with simple lists. The order of top level things
should depend on the semantics. Your suggestion sounds good.
