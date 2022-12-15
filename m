From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-chef: init at 0.1.50
Date: Thu, 15 Dec 2022 00:42:56 +0000
Message-ID: <206068.rc1049106132@nixpkgs.nixlore.dev>
In-Reply-To: <206068.patch.56472fc512f7@nixpkgs.nixlore.dev>
References: <206068@nixpkgs.nixlore.dev> <206068.patch.56472fc512f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206068#discussion_r1049106132
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15358,6 +15358,7 @@ with pkgs;
>    cargo-make = callPackage ../development/tools/rust/cargo-make {
>      inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
>    };
> +  cargo-chef = callPackage ../development/tools/rust/cargo-chef { };

this should be in mostly alphabetical order
