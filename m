From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Thu, 25 Jun 2020 13:28:07 +0000
Message-ID: <91353.rc445557525@nixpkgs.nixlore.dev>
In-Reply-To: <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r445557525
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml b/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml
> @@ -0,0 +1,11 @@
> +[package]
> +name = "nixos-generate-config"

I think we should have a single crate (and binary) for the Rust NixOS tools. That should cut down on the binary size if we rewrite nixos-rebuild, nixos-install, switch-to-configuration etc. in Rust.
