From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Wed, 10 May 2023 18:48:06 +0000
Message-ID: <226830.rc1190281928@nixpkgs.nixlore.dev>
In-Reply-To: <226830.rc1173657839@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.rc1173657839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1190281928
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    repo = "alice-lg";
> +    rev = version;
> +    hash = "sha256-BdhbHAFqyQc8UbVm6eakbVmLS5QgXhr06oxoc6vYtsM=";
> +  };
> +
> +  vendorSha256 = "sha256-SNF46uUTRCaa9qeGCfkHBjyo4BWOlpRaTDq+Uha08y8=";
> +
> +  ui = stdenv.mkDerivation {

Okay done
