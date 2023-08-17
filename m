From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.25 -> 0.0.26
Date: Thu, 17 Aug 2023 07:29:12 +0000
Message-ID: <249381.rc1296788907@nixpkgs.nixlore.dev>
In-Reply-To: <249381.rc1296154748@nixpkgs.nixlore.dev>
References: <249381@nixpkgs.nixlore.dev> <249381.rc1296154748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249381#discussion_r1296788907
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
> @@ -92,19 +100,19 @@ stdenv.mkDerivation rec {
> [...]
>      '';
> -    homepage = "https://mgerhardy.github.io/vengi/";
> -    downloadPage = "https://github.com/mgerhardy/vengi/releases";
> -    license = [ licenses.mit licenses.cc-by-sa-30 ];
> -    maintainers = with maintainers; [ fgaz ];
> -    platforms = platforms.all;
> +    maintainers = with lib.maintainers; [ fgaz ];
> +    platforms = lib.platforms.all;

Understood! Commit removed.
