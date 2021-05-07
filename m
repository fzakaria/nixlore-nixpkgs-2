From: "sassman" <sassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rec: init at 0.5.2
Date: Fri, 07 May 2021 22:29:53 +0000
Message-ID: <121699.rc628578923@nixpkgs.nixlore.dev>
In-Reply-To: <121699.patch.c8d9af9f4a5e@nixpkgs.nixlore.dev>
References: <121699@nixpkgs.nixlore.dev> <121699.patch.c8d9af9f4a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121699#discussion_r628578923
X-GitHub-Login: sassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/t-rec/default.nix b/pkgs/misc/t-rec/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  binPath = lib.makeBinPath [
> +    imagemagick
> +    ffmpeg
> +  ];
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "t-rec";
> +  version = "0.5.2";

"0.6.0" came out today, that brings up the question can I somehow contribute to keep it updated here? Or is there any auto PR-on-CI thing as it [exists for brew](https://github.com/marketplace/actions/homebrew-bump-formula)?
