From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: allow passing flags to the test suite(s)
Date: Thu, 10 Jun 2021 11:48:05 +0000
Message-ID: <126364.rc649106831@nixpkgs.nixlore.dev>
In-Reply-To: <126364.rc648777048@nixpkgs.nixlore.dev>
References: <126364@nixpkgs.nixlore.dev> <126364.rc648777048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126364#discussion_r649106831
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -58,7 +58,7 @@ in
>  , pkg-configDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? [], benchmarkPkgconfigDepends ? []
>  , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? [], testFrameworkDepends ? []
>  , benchmarkDepends ? [], benchmarkHaskellDepends ? [], benchmarkSystemDepends ? [], benchmarkFrameworkDepends ? []
> -, testTarget ? ""
> +, testTarget ? "", testFlags ? []

I was thinking that ideally this documentation could go here in `pkgs/development/haskell-modules/generic-builder.nix`, immediately above the place where it is defined.

Although it would be good if we could generate the manual directly from this file.
