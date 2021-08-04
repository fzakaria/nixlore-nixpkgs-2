From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprotobuf-mutator: init at 1.0
Date: Wed, 04 Aug 2021 14:41:15 +0000
Message-ID: <132488.rc682682474@nixpkgs.nixlore.dev>
In-Reply-To: <132488.rc682097715@nixpkgs.nixlore.dev>
References: <132488@nixpkgs.nixlore.dev> <132488.rc682097715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132488#discussion_r682682474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprotobuf-mutator/default.nix b/pkgs/development/libraries/libprotobuf-mutator/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, pkg-config
> +, protobuf
> +, zlib
> +}:
> +
> +let
> +  # See `src/cmake/external/googletest.cmake`.
> +  googletest_src = fetchFromGitHub {

Can we re-use https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtest/default.nix ?
