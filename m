From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-build-profiler: init at unstable-2022-07-09
Date: Mon, 11 Jul 2022 09:54:36 +0000
Message-ID: <180894.rc917751112@nixpkgs.nixlore.dev>
In-Reply-To: <180894.patch.b22a172c4b92@nixpkgs.nixlore.dev>
References: <180894@nixpkgs.nixlore.dev> <180894.patch.b22a172c4b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180894#discussion_r917751112
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-build-profiler/default.nix b/pkgs/development/python-modules/nix-build-profiler/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +, psutil
> +, prefixed
> +#, gnumake-tokenpool # TODO add to nixpkgs
> +, writeText
> +}:
> +
> +let
> +  gnumake-tokenpool = buildPythonPackage {

Why not just add it to nixpkgs?
