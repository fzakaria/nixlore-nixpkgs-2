From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 21:51:24 +0000
Message-ID: <212328.rc1085977693@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085976782@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085976782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085977693
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/deps.nix b/pkgs/development/libraries/flutter-engine/deps.nix
> @@ -0,0 +1,736 @@
> [...]
> +    version = "git_revision:b6592742d9f1a82af319f46eda3d59a61e89b91b";
> +    sha256 = "sha256-4g3KJYlnf9sD1ej94uyg4R7Ob0eKuzhEnIJcI7qe5cg=";
> +  };
> +  "src/flutter/third_party/gn" = fetchcipd {
> +    package = "gn/gn/\${platform}";
> +    version = "git_revision:b79031308cc878488202beb99883ec1f2efd9a6d";
> +    sha256 = "sha256-QotGyiQ9Ixgw0Apg7oFX7Cfs4jJKEhbDBo3r+o/4AcY=";
> +  };

I've mentioned in the comment that it would be the [DEPS](https://github.com/flutter/engine/blob/857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/DEPS) file in the engine's repo.
