From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.7.0 -> 0.8.0
Date: Fri, 11 Jun 2021 11:50:24 +0000
Message-ID: <126059.rc649915276@nixpkgs.nixlore.dev>
In-Reply-To: <126059.rc647550279@nixpkgs.nixlore.dev>
References: <126059@nixpkgs.nixlore.dev> <126059.rc647550279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126059#discussion_r649915276
X-GitHub-Login: timbertson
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

That sounds good, this update script is creaking at the seams. But that will need more work I'm afraid
