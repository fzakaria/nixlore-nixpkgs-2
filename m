From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbcsr: init at 2.5.0
Date: Thu, 25 May 2023 11:29:28 +0000
Message-ID: <233842.rc1205378467@nixpkgs.nixlore.dev>
In-Reply-To: <233842.patch.4f2313dd9064@nixpkgs.nixlore.dev>
References: <233842@nixpkgs.nixlore.dev> <233842.patch.4f2313dd9064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233842#discussion_r1205378467
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dbcsr/default.nix b/pkgs/development/libraries/science/math/dbcsr/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gfortran
> +    python3
> +    cmake
> +    pkg-config
> +    fypp
> +    openssh

This is probably only needed for the mpirun test? I.e. openssh can go in `checkInputs`?
