From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ra-multiplex: init at 0.2.2
Date: Tue, 27 Jun 2023 04:17:54 +0000
Message-ID: <239157.rc1243120666@nixpkgs.nixlore.dev>
In-Reply-To: <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
References: <239157@nixpkgs.nixlore.dev> <239157.patch.36625c84a76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239157#discussion_r1243120666
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16737,6 +16737,7 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>    rust-analyzer = callPackage ../development/tools/rust/rust-analyzer/wrapper.nix { };
> +  ra-multiplex = callPackage ../development/tools/rust/ra-multiplex/default.nix {};

Please sort it alphabetically.
