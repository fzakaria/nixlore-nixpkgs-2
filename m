From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Fri, 22 Sep 2023 14:02:47 +0000
Message-ID: <254309.rc1334427115@nixpkgs.nixlore.dev>
In-Reply-To: <254309.rc1328654516@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev> <254309.rc1328654516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#discussion_r1334427115
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -26,6 +27,10 @@ buildPythonPackage rec {
>      hash = "sha256-XVPYr7JwxeZfZ68+vQ7a7MNiAfJ2bvMbM3R1ryVJ+OU=";
>    };
>  
> +  nativeBuildInputs = [
> +    flit

https://github.com/solokeys/solo1-cli/blob/5b0fde3ee3d48e48a3acb83c6f21ae7f0abcffc6/pyproject.toml#L2C1-L2C1
