From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timg: 1.5.1 -> 1.5.2
Date: Thu, 17 Aug 2023 12:56:35 +0000
Message-ID: <249730.rc1297184209@nixpkgs.nixlore.dev>
In-Reply-To: <249730.patch.f1096ca53829@nixpkgs.nixlore.dev>
References: <249730@nixpkgs.nixlore.dev> <249730.patch.f1096ca53829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249730#discussion_r1297184209
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/timg/default.nix b/pkgs/tools/graphics/timg/default.nix
> @@ -44,10 +48,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {

If you want, you can also get rid of `with lib;` and add `meta.mainProgram` attribute.
