From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bump: init at 1.1.1
Date: Tue, 26 Sep 2023 10:45:48 +0000
Message-ID: <257410.rc1337013029@nixpkgs.nixlore.dev>
In-Reply-To: <257410.rc1337006007@nixpkgs.nixlore.dev>
References: <257410@nixpkgs.nixlore.dev> <257410.rc1337006007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257410#discussion_r1337013029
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

My general understanding is that we shouldn't yet.

![2023-09-25_19-14](https://github.com/NixOS/nixpkgs/assets/89321978/c61ba4f9-16bd-4566-85d4-faeb44921a4d)

This is from yesterday.
