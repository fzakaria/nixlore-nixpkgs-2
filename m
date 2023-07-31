From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offpunk: 1.9.2 -> 1.10
Date: Mon, 31 Jul 2023 14:23:25 +0000
Message-ID: <246347.rc1279376424@nixpkgs.nixlore.dev>
In-Reply-To: <246347.patch.891b97ca5c65@nixpkgs.nixlore.dev>
References: <246347@nixpkgs.nixlore.dev> <246347.patch.891b97ca5c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246347#discussion_r1279376424
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
> @@ -39,7 +40,7 @@ python3Packages.buildPythonPackage rec {
>      owner = "~lioploum";
>      repo = "offpunk";
>      rev = "v${version}";
> -    sha256 = "sha256-CYsuoj5/BaaboDRtcOrGzJoZDCfOLs7ROVWLVjOAnRU=";
> +    sha256 = "sha256-+jGKPPnKZHn+l6VAwuae6kICwR7ymkYJjsM2OHQAEmU=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
