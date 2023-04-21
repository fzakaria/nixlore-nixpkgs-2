From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Fri, 21 Apr 2023 11:25:00 +0000
Message-ID: <226830.rc1173657839@nixpkgs.nixlore.dev>
In-Reply-To: <226830.patch.c2690b654483@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.patch.c2690b654483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1173657839
X-GitHub-Login: RaitoBezarius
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

This should be added to the passthru `passthru.ui = ui;`
