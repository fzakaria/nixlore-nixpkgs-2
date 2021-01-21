From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add musl-libc targets to bootstrapping
Date: Thu, 21 Jan 2021 15:25:49 +0000
Message-ID: <109919.rc561968921@nixpkgs.nixlore.dev>
In-Reply-To: <109919.patch.0b8620e9b6f8@nixpkgs.nixlore.dev>
References: <109919@nixpkgs.nixlore.dev> <109919.patch.0b8620e9b6f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109919#discussion_r561968921
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_49.nix b/pkgs/development/compilers/rust/1_49.nix
> @@ -39,9 +39,11 @@ import ./default.nix {
>    bootstrapHashes = {
>      i686-unknown-linux-gnu = "7fdb8836a1f0427d5b47e6a2d496f67ebff04350407411f57cf20c9b3544e26f";
>      x86_64-unknown-linux-gnu = "950420a35b2dd9091f1b93a9ccd5abc026ca7112e667f246b1deb79204e2038b";
> +    x86_64-unknown-linux-musl = "4ed9627f57b4e0b9807fc5e7513d9731f4791668b7f875b9e44e65e21072c56f";

Last time I checked musl binaries also require musl when doing patchelf. Did this work for you?
