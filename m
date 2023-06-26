From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-rs: init at 0.1.3
Date: Mon, 26 Jun 2023 18:31:49 +0000
Message-ID: <218590.rc1242595735@nixpkgs.nixlore.dev>
In-Reply-To: <218590.rc1122721965@nixpkgs.nixlore.dev>
References: <218590@nixpkgs.nixlore.dev> <218590.rc1122721965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218590#discussion_r1242595735
X-GitHub-Login: Amanse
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

Yup, it is working on archive of a different version, updating title of PR as well
