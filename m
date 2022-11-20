From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Sun, 20 Nov 2022 07:46:21 +0000
Message-ID: <181787.rc1027241479@nixpkgs.nixlore.dev>
In-Reply-To: <181787.r1187221354@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.r1187221354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1027241479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rsocket-cpp/default.nix b/pkgs/development/libraries/rsocket-cpp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_EXAMPLES=off"
> +    "-DBUILD_TESTS=off"
> +    "-Wno-dev"

Why no tests?
