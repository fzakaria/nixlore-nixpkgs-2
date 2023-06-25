From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-rs: init at 0.1.3
Date: Sun, 25 Jun 2023 06:11:37 +0000
Message-ID: <218590.rc1241048241@nixpkgs.nixlore.dev>
In-Reply-To: <218590.rc1122721965@nixpkgs.nixlore.dev>
References: <218590@nixpkgs.nixlore.dev> <218590.rc1122721965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218590#discussion_r1241048241
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/game-rs/default.nix b/pkgs/misc/game-rs/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, steam-run
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "game-rs";
> +  version = "0.1.1-1";
> +
> +  src = fetchurl {

Did you ever figure this out?
