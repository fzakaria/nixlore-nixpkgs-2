From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Tue, 16 Nov 2021 17:54:23 +0000
Message-ID: <131833.rc750527181@nixpkgs.nixlore.dev>
In-Reply-To: <131833.patch.d3f1b7d32d61@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev> <131833.patch.d3f1b7d32d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#discussion_r750527181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chez-racket/default.nix b/pkgs/development/compilers/chez-racket/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner  = "racket";
> +    repo   = "ChezScheme";
> +    rev    = "f1f2294be7809bbc15c05af6f7a99e2b47070c18";
> +    sha256 = "wXjPyTKqIifRKoeBOn+G+pq9QK/1suTe5VqqZNanSOI=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ coreutils ]

coreutils is already part of the stdenv and does not need to be listed here.
