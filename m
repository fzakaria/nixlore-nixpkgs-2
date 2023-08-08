From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Tue, 08 Aug 2023 20:19:30 +0000
Message-ID: <247425.rc1287648679@nixpkgs.nixlore.dev>
In-Reply-To: <247425.rc1287549342@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev> <247425.rc1287549342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#discussion_r1287648679
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
> @@ -1,31 +1,38 @@
> [...]
>  , alsa-lib
>  , darwin
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "termusic";
> -  version = "0.7.10";
> +  version = "v0.7.11";

Ok got it. I fully agree.
