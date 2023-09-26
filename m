From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bump: init at 1.1.1
Date: Tue, 26 Sep 2023 10:57:47 +0000
Message-ID: <257410.rc1337025496@nixpkgs.nixlore.dev>
In-Reply-To: <257410.rc1337006007@nixpkgs.nixlore.dev>
References: <257410@nixpkgs.nixlore.dev> <257410.rc1337006007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257410#discussion_r1337025496
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17267,6 +17267,7 @@ with pkgs;
>    cargo-binutils = callPackage ../development/tools/rust/cargo-binutils { };
>    cargo-bloat = callPackage ../development/tools/rust/cargo-bloat { };
>    cargo-bolero = callPackage ../development/tools/rust/cargo-bolero { };
> +  cargo-bump = callPackage ../development/tools/rust/cargo-bump { };

Here's the [link](https://github.com/NixOS/nixpkgs/blob/f4822bb295ea194a1278af287771c615636cbcbf/pkgs/by-name/README.md#manual-migration-guidelines). It does seem to suggest that it should be initalized like that:

> This is the recommended way to add new top-level packages to Nixpkgs [when possible](https://github.com/NixOS/nixpkgs/blob/f4822bb295ea194a1278af287771c615636cbcbf/pkgs/by-name/README.md#limitations).

Do you want me to?
