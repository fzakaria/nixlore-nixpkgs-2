From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Tue, 23 Jun 2020 18:08:17 +0000
Message-ID: <91353.rc444413104@nixpkgs.nixlore.dev>
In-Reply-To: <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r444413104
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs b/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs
> @@ -0,0 +1,114 @@
> [...]
> +        out_dir: String::from("/etc/nixos"),
> +        root_dir: String::from("/"),
> +        force: false,
> +        no_filesystems: false,
> +        show_hardware_config: false,
> +        show_help: false,
> +    };
> +    loop {

Did you consider `clap` or if you are really against a lot of dependencies perhaps `getopts`? Nice thing about `clap` is that it can also generate shell completions for you, etc. Plus has nice usage information.
