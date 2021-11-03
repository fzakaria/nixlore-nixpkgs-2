From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 16:35:44 +0000
Message-ID: <144197.rc742128614@nixpkgs.nixlore.dev>
In-Reply-To: <144197.rc742003005@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev> <144197.rc742003005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#discussion_r742128614
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -40,5 +40,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.lgpl3Only;
>      maintainers = [ maintainers.symphorien ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

It doesn't work right now because of nix 2.4 bump, but we can update it later on when `nix-du` is updated with the fix.
