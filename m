From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-shuttle: 0.18.0 -> 0.19.0
Date: Tue, 20 Jun 2023 15:21:13 +0000
Message-ID: <238766.rc1235432940@nixpkgs.nixlore.dev>
In-Reply-To: <238766.patch.d3382224d525@nixpkgs.nixlore.dev>
References: <238766@nixpkgs.nixlore.dev> <238766.patch.d3382224d525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238766#discussion_r1235432940
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-shuttle/default.nix b/pkgs/development/tools/rust/cargo-shuttle/default.nix
> @@ -30,13 +28,10 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    curl
>      pkg-config
>    ];
>  
>    buildInputs = [
> -    curl
> -    libgit2_1_5
>      openssl

~According to [this commit](https://github.com/shuttle-hq/shuttle/pull/879), it might be possible to remove `openssl`.~

Ignore this: I see that upstream realized they still need `openssl` for now in https://github.com/shuttle-hq/shuttle/pull/1023.
