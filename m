From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itm: init at 0.3.1
Date: Tue, 02 Nov 2021 18:03:04 +0000
Message-ID: <143750.rc741344547@nixpkgs.nixlore.dev>
In-Reply-To: <143750.patch.0c1114b00508@nixpkgs.nixlore.dev>
References: <143750@nixpkgs.nixlore.dev> <143750.patch.0c1114b00508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143750#discussion_r741344547
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/itm/default.nix b/pkgs/development/tools/rust/itm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "rust-embedded";
> +    repo = pname;
> +    rev = "3e4251b42aa2e4b05ae372c47c7b835b8acae6dc";
> +    sha256 = "15pa0ydm19vz8p3wairpx3vqzc55rp4lgki143ybgw44sgf8hraj";
> +  };
> +
> +  cargoSha256 = "1d748vh1ig8r0cd70lsnw9fdmanic4jxxibbbagd5mrh8462v64v";
> +  cargoPatches = [ ./itm_cargo_lock.patch ];

I'm curious why this is the necessary. Please upstream if it fixes the build.
