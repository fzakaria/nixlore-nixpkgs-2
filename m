From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Mon, 24 Jul 2023 18:38:12 +0000
Message-ID: <243283.rc1272619964@nixpkgs.nixlore.dev>
In-Reply-To: <243283.rc1263979068@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev> <243283.rc1263979068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#discussion_r1272619964
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -75,6 +75,7 @@ in stdenv.mkDerivation rec {
>      "--release-channel=stable"
>      "--set=build.rustc=${rustc}/bin/rustc"
>      "--set=build.cargo=${cargo}/bin/cargo"
> +    "--tools=rustc"

Ahh, I forgot the check `libexec`

fix in #245225, thanks for pointing this out
