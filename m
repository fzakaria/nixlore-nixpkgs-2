From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Tue, 23 Jun 2020 12:31:17 +0000
Message-ID: <91353.rc444185836@nixpkgs.nixlore.dev>
In-Reply-To: <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r444185836
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml b/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml
> @@ -0,0 +1,10 @@
> +[package]
> +name = "nixos-generate-config"
> +version = "0.1.0"
> +authors = ["Jörg Thalheim <joerg@thalheim.io>"]

I might want to fix this... I assume authors is optional?
