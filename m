From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcolor: fix build
Date: Wed, 07 Jul 2021 07:38:31 +0000
Message-ID: <129500.rc665120689@nixpkgs.nixlore.dev>
In-Reply-To: <129500.rc665109196@nixpkgs.nixlore.dev>
References: <129500@nixpkgs.nixlore.dev> <129500.rc665109196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129500#discussion_r665120689
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcolor/default.nix b/pkgs/tools/graphics/xcolor/default.nix
> @@ -11,7 +11,8 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-rHqK05dN5lrvDNbRCWGghI7KJwWzNCuRDEThEeMzmio=";
>    };
>  
> -  cargoSha256 = "sha256-lHOT/P1Sh1b53EkPIQM3l9Tozdqh60qlUDdjthj32jM=";
> +  cargoPatches = [ ./update-cargo-lock.diff  ];

https://github.com/Soft/xcolor/pull/22
