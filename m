From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Tue, 23 Jun 2020 12:31:56 +0000
Message-ID: <91353.rc444186188@nixpkgs.nixlore.dev>
In-Reply-To: <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r444186188
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/default.nix b/nixos/modules/installer/tools/nixos-generate-config/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildInputs = [
> +    rustc
> +    cargo
> +  ];
> +
> +  buildPhase = ''
> +    ln -sfn ${vendoredCrates}/vendor/ vendor

See Ma, no cursed fixed-input derivation!
