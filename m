From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Sun, 21 Aug 2022 02:36:17 +0000
Message-ID: <187607.rc950776271@nixpkgs.nixlore.dev>
In-Reply-To: <187607.patch.71249330b355@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.patch.71249330b355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r950776271
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jfecher";
> +    repo = "ante";
> +    rev = "187c284ecd3d8d60881f2f55feef47a051654c71";
> +    sha256 = "sha256-drNEUISPgVZSFYjWh+yNMEx3aL+lKRQl8nQAlWRogbY=";
> +  };
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Seems like upstream just committed a `Cargo.lock`.
