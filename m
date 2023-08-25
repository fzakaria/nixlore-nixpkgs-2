From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citron: init at 0.15.0
Date: Fri, 25 Aug 2023 11:53:16 +0000
Message-ID: <250939.rc1305566772@nixpkgs.nixlore.dev>
In-Reply-To: <250939.rc1305547169@nixpkgs.nixlore.dev>
References: <250939@nixpkgs.nixlore.dev> <250939.rc1305547169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250939#discussion_r1305566772
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/citron/default.nix b/pkgs/tools/misc/citron/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dbus
> +, fetchCrate
> +, installShellFiles
> +, lib
> +, pkg-config
> +, rustPlatform
> +}:
> +

I guess there's the last point at https://nixos.org/manual/nixpkgs/stable/#sec-syntax
