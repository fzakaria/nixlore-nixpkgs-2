From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: no relation to mesa so set platforms directly
Date: Mon, 27 Jun 2022 12:15:17 +0000
Message-ID: <179283.rc907318246@nixpkgs.nixlore.dev>
In-Reply-To: <179283.rc907069101@nixpkgs.nixlore.dev>
References: <179283@nixpkgs.nixlore.dev> <179283.rc907069101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179283#discussion_r907318246
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
> @@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.djcbsoftware.nl/code/mu/";
>      changelog = "https://github.com/djcb/mu/releases/tag/v${version}";
>      maintainers = with maintainers; [ antono chvp peterhoeg ];
> -    platforms = platforms.mesaPlatforms;
> +    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

Makes perfect sense. 

The rest of the noise in that file is just due to `nixpkgs-fmt`.
