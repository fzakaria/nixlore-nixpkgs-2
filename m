From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-rs: init at 0.1.3
Date: Tue, 29 Aug 2023 11:00:13 +0000
Message-ID: <218590.rc1308644593@nixpkgs.nixlore.dev>
In-Reply-To: <218590.rc1306859067@nixpkgs.nixlore.dev>
References: <218590@nixpkgs.nixlore.dev> <218590.rc1306859067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218590#discussion_r1308644593
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/game-rs/default.nix b/pkgs/misc/game-rs/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "game-rs";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "amanse";
> +    repo = "game-rs";
> +    rev = "refs/tags/v${version}";

I'll try building on a proper azure vm, maybe codespaces doesn't clear /nix/store properly with the permission and their weird fs
