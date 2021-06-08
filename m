From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.7.0 -> 0.8.0
Date: Tue, 08 Jun 2021 15:22:50 +0000
Message-ID: <126059.rc647550279@nixpkgs.nixlore.dev>
In-Reply-To: <126059.patch.9012ed2a80c8@nixpkgs.nixlore.dev>
References: <126059@nixpkgs.nixlore.dev> <126059.patch.9012ed2a80c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126059#discussion_r647550279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
> @@ -18,20 +18,23 @@ stdenv.mkDerivation rec {
> [...]
> +        --replace-attr version \
> +        --set owner timbertson \
> +        --set repo gup \
> +        --set type fetchFromGitHub \
> +        --set rev 'version-{version}' \
> +        --modify-nix default.nix
> +    ''
> +  ];

This can most likely be replaced with nix-update.
