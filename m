From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsrx: 1.0.0 -> 1.0.2
Date: Sat, 16 Jul 2022 02:54:25 +0000
Message-ID: <181496.rc922616953@nixpkgs.nixlore.dev>
In-Reply-To: <181496.patch.79d4e41e6473@nixpkgs.nixlore.dev>
References: <181496@nixpkgs.nixlore.dev> <181496.patch.79d4e41e6473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181496#discussion_r922616953
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fsrx/default.nix b/pkgs/tools/misc/fsrx/default.nix
> @@ -2,16 +2,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "fsrx";
> -  version = "1.0.0";
> +  version = "1.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "coloradocolby";

The repo was moved to https://github.com/thatvegandev/fsrx, please also update this and meta.homepage
