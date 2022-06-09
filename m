From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra-cpp-driver: init at 2.16.2
Date: Thu, 09 Jun 2022 20:17:08 +0000
Message-ID: <176535.rc893917607@nixpkgs.nixlore.dev>
In-Reply-To: <176535.patch.ac769bb15800@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev> <176535.patch.ac769bb15800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535#discussion_r893917607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      repo = "cpp-driver";
> +      rev = "refs/tags/${version}";
> +      sha256 = "sha256-NAvaRLhEvFjSmXcyM039wLC6IfLws2rkeRpbE5eL/rQ=";
> +    };
> +
> +    LIBUV_ROOT_DIR = "${libuv}/";
> +    nativeBuildInputs = [ cmake ];
> +    buildInputs = [ zlib libuv openssl.dev ];

The dev output should be choosen automatically here.
