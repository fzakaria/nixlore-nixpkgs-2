From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itm: init at 0.3.1
Date: Thu, 11 Nov 2021 00:38:18 +0000
Message-ID: <143750.rc747116517@nixpkgs.nixlore.dev>
In-Reply-To: <143750.rc741344663@nixpkgs.nixlore.dev>
References: <143750@nixpkgs.nixlore.dev> <143750.rc741344663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143750#discussion_r747116517
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/itm/default.nix b/pkgs/development/tools/rust/itm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoSha256 = "1d748vh1ig8r0cd70lsnw9fdmanic4jxxibbbagd5mrh8462v64v";
> +  cargoPatches = [ ./itm_cargo_lock.patch ];
> +
> +  meta = with lib; {
> +    description = "A Rust crate and tool itmdump to parse and dump ARM ITM packets";
> +    homepage = "https://github.com/rust-embedded/itm";
> +    license = licenses.asl20;
> +    maintainers = [ ];

Added in #145441 which I've rebased onto.
