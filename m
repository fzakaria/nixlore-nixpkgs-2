From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 14:37:45 +0000
Message-ID: <144197.rc742006627@nixpkgs.nixlore.dev>
In-Reply-To: <144197.rc742003005@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev> <144197.rc742003005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#discussion_r742006627
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -40,5 +40,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.lgpl3Only;
>      maintainers = [ maintainers.symphorien ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

nix-du works for me on darwin :) (0.3.4 from nixpkgs 2182da1de8081da92f3c5c04e3fa5e5452266afc)
