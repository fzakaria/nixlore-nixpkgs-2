From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Sun, 21 Aug 2022 08:37:06 +0000
Message-ID: <187607.rc950808848@nixpkgs.nixlore.dev>
In-Reply-To: <187607.rc950776271@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.rc950776271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r950808848
X-GitHub-Login: ehllie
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

Yes, I asked the upstream maintainer for that, and they did it just after I made my PR.
