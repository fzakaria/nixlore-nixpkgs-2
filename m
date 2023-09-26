From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bump: init at 1.1.1
Date: Tue, 26 Sep 2023 10:50:52 +0000
Message-ID: <257410.rc1337018267@nixpkgs.nixlore.dev>
In-Reply-To: <257410.rc1337006007@nixpkgs.nixlore.dev>
References: <257410@nixpkgs.nixlore.dev> <257410.rc1337006007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257410#discussion_r1337018267
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17267,6 +17267,7 @@ with pkgs;
>    cargo-binutils = callPackage ../development/tools/rust/cargo-binutils { };
>    cargo-bloat = callPackage ../development/tools/rust/cargo-bloat { };
>    cargo-bolero = callPackage ../development/tools/rust/cargo-bolero { };
> +  cargo-bump = callPackage ../development/tools/rust/cargo-bump { };

For existing packages, no. But this one is an init, right?
