From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hipsparse: init at 2.3.1-5.3.1
Date: Thu, 03 Nov 2022 14:00:48 +0000
Message-ID: <197487.rc1012941395@nixpkgs.nixlore.dev>
In-Reply-To: <197487.patch.0b45a8f1fb9b@nixpkgs.nixlore.dev>
References: <197487@nixpkgs.nixlore.dev> <197487.patch.0b45a8f1fb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197487#discussion_r1012941395
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hipsparse/default.nix b/pkgs/development/libraries/hipsparse/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +, rocsparse
> +, hip
> +, gfortran
> +, git
> +, fetchzip ? null
> +, gtest ? null
> +, buildTests ? false
> +, rocmVersion ? "5.3.1" # hipSPARSE depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
