From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] august: init at unstable-2023-08-13
Date: Sat, 19 Aug 2023 19:38:52 +0000
Message-ID: <250232.rc1299244501@nixpkgs.nixlore.dev>
In-Reply-To: <250232.rc1299244061@nixpkgs.nixlore.dev>
References: <250232@nixpkgs.nixlore.dev> <250232.rc1299244061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250232#discussion_r1299244501
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/august/default.nix b/pkgs/development/compilers/august/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "42b8a1bf5ca079aca1769d92315f70b193a9cd4a";
> +    hash = "sha256-58DZMoRH9PBbM4sok/XbUcwSXBeqUAmFZpffdMKQ+dE=";
> +  };
> +
> +  cargoHash = "sha256-/GvBbsSL0dZ0xTystIpb8sk1nNg5hmP4yceCHlh7EQE=";
> +
> +  postInstall = ''
> +    mv $out/bin/{august-cli,ag}

This is what upstream documented: https://github.com/yoav-lavi/august#cli-usage-cli-command-tbd

> ```
> ag -o / --output [OUTPUT] (json|toml|yaml) [INPUT]
> ```
