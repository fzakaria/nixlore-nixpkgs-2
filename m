From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meep: init at 1.25.0
Date: Mon, 06 Feb 2023 16:06:48 +0000
Message-ID: <214924.rc1097594898@nixpkgs.nixlore.dev>
In-Reply-To: <214924.rc1097530611@nixpkgs.nixlore.dev>
References: <214924@nixpkgs.nixlore.dev> <214924.rc1097530611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214924#discussion_r1097594898
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  format = "other";
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    gfortran
> +    pkg-config
> +    swig
> +    mpi

Interestingly yes. If removed the checkPhase will fail with undefined reference errors.
