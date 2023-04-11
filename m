From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] I2p: 2.1.0 -> 2.2.0
Date: Tue, 11 Apr 2023 21:51:48 +0000
Message-ID: <224443.rc1163367433@nixpkgs.nixlore.dev>
In-Reply-To: <224443.patch.729be44d98ef@nixpkgs.nixlore.dev>
References: <224443@nixpkgs.nixlore.dev> <224443.patch.729be44d98ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224443#discussion_r1163367433
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
> @@ -13,11 +13,15 @@
>  
>  stdenv.mkDerivation rec {

Could you switch this over to using `stdenv.mkDerivation (finalAttrs: {` instead of `rec`? (Introduced in <https://github.com/NixOS/nixpkgs/pull/119942>.)
