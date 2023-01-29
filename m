From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: fix pname usage
Date: Sun, 29 Jan 2023 02:01:47 +0000
Message-ID: <213269.rc1089849262@nixpkgs.nixlore.dev>
In-Reply-To: <213269.rc1089848852@nixpkgs.nixlore.dev>
References: <213269@nixpkgs.nixlore.dev> <213269.rc1089848852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213269#discussion_r1089849262
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -7,7 +7,7 @@
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  name = "cotp";

it might be caused by this: https://github.com/NixOS/nixpkgs/blob/9b97ad7b4330aacda9b2343396eb3df8a853b4fc/pkgs/build-support/rust/fetch-cargo-tarball/default.nix#L94
