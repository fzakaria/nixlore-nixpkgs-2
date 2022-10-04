From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libertine: rename name to pname&version
Date: Tue, 04 Oct 2022 15:44:35 +0000
Message-ID: <193940.rc987055932@nixpkgs.nixlore.dev>
In-Reply-To: <193940.rc985197167@nixpkgs.nixlore.dev>
References: <193940@nixpkgs.nixlore.dev> <193940.rc985197167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193940#discussion_r987055932
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/libertine/default.nix b/pkgs/data/fonts/libertine/default.nix
> @@ -38,6 +41,9 @@ stdenv.mkDerivation {
>      install -m444 -Dt $out/share/texmf/fonts/map       *.map
>    '';
>  
> +  outputHashMode = "recursive";
> +  outputHash = "sha256-/uFOwccWksnShoOhCnhvNFQFswmupUyFiUNkgF/JuUw=";

Fixed, sorry.
