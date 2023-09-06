From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cartridges: 2.2.1 -> 2.3
Date: Wed, 06 Sep 2023 05:36:45 +0000
Message-ID: <252415.rc1316754324@nixpkgs.nixlore.dev>
In-Reply-To: <252415.patch.ca70b0e9ddbd@nixpkgs.nixlore.dev>
References: <252415@nixpkgs.nixlore.dev> <252415.patch.ca70b0e9ddbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252415#discussion_r1316754324
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "kra-mo";
>      repo = "cartridges";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-d0c0043kssPvGxs6FygDkTKZoYtFge2cH4MIhz2vVYk=";
> +    hash = "sha256-d0c0043kssPvGxs6FygDkTKZoYtFge2cH4MIhz2vVYk=";

squash the commits
