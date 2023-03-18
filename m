From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Sat, 18 Mar 2023 13:54:15 +0000
Message-ID: <221183.rc1141023074@nixpkgs.nixlore.dev>
In-Reply-To: <221183.rc1136766366@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev> <221183.rc1136766366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#discussion_r1141023074
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, dbus
> +, openssl }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-ps-rs";
> +  version = "6.5.0";
> +
> +  nativeBuildInputs = [ pkg-config libgpg-error gpgme dbus ];

In fact, I had my own flake for this project that I was using to build it and I only included gpgme into buildInputs.
