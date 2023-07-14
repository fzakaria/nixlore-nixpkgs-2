From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Fri, 14 Jul 2023 19:48:04 +0000
Message-ID: <243283.rc1264094219@nixpkgs.nixlore.dev>
In-Reply-To: <243283.rc1263979111@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev> <243283.rc1263979111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#discussion_r1264094219
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -56,7 +56,7 @@ rec {
>      # binaries. The lib.rmeta object inside the ar archive should contain an
>      # .rmeta section, but it is removed. Luckily, this doesn't appear to be an
>      # issue for Rust builds produced by Nix.
> -    dontStrip = stdenv.isDarwin;
> +    dontStrip = true;

not sure what exactly happened in this release, I assumed it was something similar to what was said in the comments
