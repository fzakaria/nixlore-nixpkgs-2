From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Tue, 23 Jun 2020 18:54:26 +0000
Message-ID: <91353.rc444438517@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc444413104@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc444413104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r444438517
X-GitHub-Login: Mic92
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

Yeah, I thought about that. Maybe later right now I think it quite significantly adds libraries that we would not have otherwise. And we don't need that many options right now. The current variant is more or less bug compatible with the old code.
