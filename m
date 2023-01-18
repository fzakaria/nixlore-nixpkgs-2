From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Wed, 18 Jan 2023 19:52:17 +0000
Message-ID: <181787.rc1074009830@nixpkgs.nixlore.dev>
In-Reply-To: <181787.rc1027241479@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.rc1027241479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1074009830
X-GitHub-Login: andrewhamon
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

Fixed by deleting rsocket-cpp
