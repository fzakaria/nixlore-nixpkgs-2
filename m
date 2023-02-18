From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nflz: init at 1.0.2
Date: Sat, 18 Feb 2023 09:26:36 +0000
Message-ID: <216867.rc1110946666@nixpkgs.nixlore.dev>
In-Reply-To: <216867.rc1110531567@nixpkgs.nixlore.dev>
References: <216867@nixpkgs.nixlore.dev> <216867.rc1110531567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216867#discussion_r1110946666
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nflz/default.nix b/pkgs/misc/nflz/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nflz";
> +  version = "1.0.2";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-c9+79zrIU/M1Rh+DiaLJzbrNSa4IKrYk1gP0dsabUiw=";

My other packages (2 weeks ago or so) were accepted with `sha256=` and `cargoSha256=`. Can you please explain who is right? From a quick glance, both are used in nixpkgs for existing rust packages.
