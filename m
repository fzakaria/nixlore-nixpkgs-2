From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Sun, 03 Oct 2021 15:50:52 +0000
Message-ID: <140383.rc720847872@nixpkgs.nixlore.dev>
In-Reply-To: <140383.r769601074@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.r769601074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r720847872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update-shell.nix b/pkgs/development/tools/misc/coreboot-toolchain/update-shell.nix
> @@ -0,0 +1,11 @@
> [...]
> +in
> +
> +with pkgs;
> +
> +mkShell {
> +  buildInputs = [ nix git cacert getopt nix-update ];
> +  NIX_PATH = "nixpkgs=${sources.nixpkgs}";
> +}

Why do we need this niv file?
