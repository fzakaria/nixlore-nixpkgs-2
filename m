From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove `inherit (darwin)` in all-packages.nix
Date: Thu, 29 Dec 2022 17:44:56 +0000
Message-ID: <207899.rc1059079005@nixpkgs.nixlore.dev>
In-Reply-To: <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
References: <207899@nixpkgs.nixlore.dev> <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207899#discussion_r1059079005
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/probe-run/default.nix b/pkgs/development/tools/rust/probe-run/default.nix
> @@ -1,14 +1,16 @@
> [...]
> +  stdenv,
> +  rustPlatform,
> +  fetchCrate,
> +  libiconv,
> +  libusb1,
> +  pkg-config,
> +  darwin,
>  }:

style (last comment for this, there's more occurences though)
