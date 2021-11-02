From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 23:51:07 +0000
Message-ID: <144197.rc741537912@nixpkgs.nixlore.dev>
In-Reply-To: <144197.rc741537763@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev> <144197.rc741537763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#discussion_r741537912
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -40,5 +40,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.lgpl3Only;
>      maintainers = [ maintainers.symphorien ];
>      platforms = platforms.unix;
> +    broken = lib.isDarwin;

Other places use `stdenv.isDarwin`, not `lib.isDarwin`.
