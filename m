From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs*: normalise names to better fit other packages
Date: Wed, 26 Apr 2023 13:31:12 +0000
Message-ID: <199835.rc1177886413@nixpkgs.nixlore.dev>
In-Reply-To: <199835.patch.9dc7d17ed874@nixpkgs.nixlore.dev>
References: <199835@nixpkgs.nixlore.dev> <199835.patch.9dc7d17ed874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199835#discussion_r1177886413
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -341,23 +341,16 @@ final: prev: {
> [...]
> -          url = "https://github.com/svanderburg/node2nix/commit/375a055041b5ee49ca5fb3f74a58ca197c90c7d5.patch";
> -          hash = "sha256-uVYrXptJILojeur9s2O+J/f2vyPNCaZMn1GM/NoC5n8=";
> -        })
> -        # Needed to fix packages with DOS line-endings after above patch - PR svanderburg/node2nix#314
> -        (fetchpatch {
> -          name = "convert-crlf-for-script-bin-files.patch";
> -          url = "https://github.com/svanderburg/node2nix/commit/91aa511fe7107938b0409a02ab8c457a6de2d8ca.patch";
> -          hash = "sha256-ISiKYkur/o8enKDzJ8mQndkkSC4yrTNlheqyH+LiXlU=";

@SuperSandro2000, was this second patch to node2nix removed intentionally or in error?

It is absolutely still needed
