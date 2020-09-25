From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber: init at 2020-09-23
Date: Fri, 25 Sep 2020 05:40:33 +0000
Message-ID: <98630.rc494758590@nixpkgs.nixlore.dev>
In-Reply-To: <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
References: <98630@nixpkgs.nixlore.dev> <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98630#discussion_r494758590
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/amber/default.nix b/pkgs/tools/graphics/amber/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    git
> +    pkgconfig
> +    python3
> +  ];
> +
> +  cmakeFlags = [ "-DAMBER_SKIP_TESTS=ON" ];

Put a comment above this line why the tests are disabled.
