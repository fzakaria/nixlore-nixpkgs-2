From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Thu, 25 Jun 2020 14:12:30 +0000
Message-ID: <91353.rc445589288@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc445557525@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc445557525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r445589288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml b/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml
> @@ -0,0 +1,11 @@
> +[package]
> +name = "nixos-generate-config"

I thought about the same. A multi-call binary could be added in the future to cover that.
I would leave the tools separate though and have multiple crates that may share common utility crates. But this can be also discussed once we add more Rust ports.
