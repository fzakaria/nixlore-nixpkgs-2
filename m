From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dm-sans: init at 1.002
Date: Wed, 26 Oct 2022 11:24:16 +0000
Message-ID: <194771.rc1005554059@nixpkgs.nixlore.dev>
In-Reply-To: <194771.rc1005046910@nixpkgs.nixlore.dev>
References: <194771@nixpkgs.nixlore.dev> <194771.rc1005046910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194771#discussion_r1005554059
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dm-sans/default.nix b/pkgs/data/fonts/dm-sans/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenvNoCC, lib, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {

FYI, You can using `fetchzip` like this:
https://github.com/zendo/nixpkgs/blob/703878418fd940d0770954ba8188f4184340f66f/pkgs/data/fonts/lxgw-wenkai/default.nix
