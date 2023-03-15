From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 15 Mar 2023 13:24:33 +0000
Message-ID: <221229.rc1137064012@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1137064012
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,198 +1,381 @@
> [...]
> +  PROTOC_BINARY = "${protobuf}/bin/protoc";
> +  NODE_BINARY = "${nodejs}/bin/node";
> 
> -  patches = [
> -    # Disable updated version check.
> -    ./no-version-check.patch
> -    (fetchpatch {
> -      name = "fix-mpv-args.patch";

I verified this and the below patches no longer apply. The first is fixed upstream, and the second, I think that code turned into rust and just isn't relevant anymore.
