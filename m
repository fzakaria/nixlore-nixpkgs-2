From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-hypervisor-firmware: fix build
Date: Tue, 26 Sep 2023 04:44:19 +0000
Message-ID: <257345.rc1336617976@nixpkgs.nixlore.dev>
In-Reply-To: <257345.patch.78f1398f6e75@nixpkgs.nixlore.dev>
References: <257345@nixpkgs.nixlore.dev> <257345.patch.78f1398f6e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257345#discussion_r1336617976
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -24,7 +25,9 @@ let
>      };
>    };
>  
> -  inherit (cross) rustPlatform;
> +  rustPlatform = cross.makeRustPlatform {

Can we add a comment here?
