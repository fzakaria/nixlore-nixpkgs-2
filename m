From: "mirrorwitch" <mirrorwitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg/lolcat-rs
Date: Sun, 01 Oct 2023 21:28:57 +0000
Message-ID: <258479.rc1342190571@nixpkgs.nixlore.dev>
In-Reply-To: <258479.rc1342190030@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev> <258479.rc1342190030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479#discussion_r1342190571
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lolcat-rs/default.nix b/pkgs/tools/misc/lolcat-rs/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchgit, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lolcat-rs";
> +  version = "1.5.0";
> +
> +  src = fetchgit {

I tried that first, but it failed because the upstream author didn't create any releases or tarballs.
