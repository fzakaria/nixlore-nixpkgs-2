From: "JohnTitor" <JohnTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tree: remove
Date: Wed, 19 Aug 2020 16:34:28 +0000
Message-ID: <95807.rc473167381@nixpkgs.nixlore.dev>
In-Reply-To: <95807.rc473161945@nixpkgs.nixlore.dev>
References: <95807@nixpkgs.nixlore.dev> <95807.rc473161945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95807#discussion_r473167381
X-GitHub-Login: JohnTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9450,7 +9450,6 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>    cargo-tarpaulin = callPackage ../development/tools/analysis/cargo-tarpaulin { };
> -  cargo-tree = callPackage ../tools/package-management/cargo-tree { };

Sure, added it.
