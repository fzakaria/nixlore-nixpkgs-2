From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Sat, 08 Oct 2022 16:18:15 +0000
Message-ID: <194954.rc990659869@nixpkgs.nixlore.dev>
In-Reply-To: <194954.patch.ff5c758289b2@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.patch.ff5c758289b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r990659869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "polkascan";
> +    repo = "py-sr25519-bindings";
> +    rev = "v${version}";
> +    sha256 = "sha256-Pv6pmtA6y9vnGMH0CmWHwkwiU3HaqT3QD8vDjrX4INE=";
> +  };
> +
> +  patches = [
> +    ./cargo.lock.patch

We can include this file without wrapping it in a patch.
