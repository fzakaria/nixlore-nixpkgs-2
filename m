From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tumpa: init at 0.1.1
Date: Wed, 06 Jan 2021 10:48:36 +0000
Message-ID: <108522.rc552502503@nixpkgs.nixlore.dev>
In-Reply-To: <108522.patch.e149a5c90cfe@nixpkgs.nixlore.dev>
References: <108522@nixpkgs.nixlore.dev> <108522.patch.e149a5c90cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108522#discussion_r552502503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  cargoPatches = [ ./Cargo.lock.patch ];
> +
> +  cargoSha256 = "0ifvpdizcdp2c5x2x2j1bhhy5a75q0pk7a63dmh52mlpmh45fy6r";
> +
> +  LIBCLANG_PATH = llvmPackages.libclang + "/lib";
> +
> +  propagatedBuildInputs = [
> +    python

That is a nativeBuildInput of maturin to check if python is available, right?
