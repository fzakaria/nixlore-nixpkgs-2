From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopac: init at 22.0.6
Date: Mon, 06 Feb 2023 16:04:19 +0000
Message-ID: <214935.rc1097591833@nixpkgs.nixlore.dev>
In-Reply-To: <214935.rc1097504088@nixpkgs.nixlore.dev>
References: <214935@nixpkgs.nixlore.dev> <214935.rc1097504088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214935#discussion_r1097591833
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/mopac/default.nix b/pkgs/applications/science/chemistry/mopac/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, blas
> +, lapack
> +, python3Packages
> +}:
> +
> +assert blas.isILP64 == lapack.isILP64;

Oh, ok, never mind then.
