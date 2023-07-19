From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.6.0 -> 0.11.0
Date: Wed, 19 Jul 2023 09:05:35 +0000
Message-ID: <244122.rc1267782192@nixpkgs.nixlore.dev>
In-Reply-To: <244122.rc1267739340@nixpkgs.nixlore.dev>
References: <244122@nixpkgs.nixlore.dev> <244122.rc1267739340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244122#discussion_r1267782192
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -35,12 +34,13 @@ rustPlatform.buildRustPackage rec {
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = [
> -    git
>      openssl
>    ]
>    ++ lib.optional stdenv.isDarwin SystemConfiguration;

I am not really fluent with the darwin-specific changes. Are you satisfied with the current state ?
