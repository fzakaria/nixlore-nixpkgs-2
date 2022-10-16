From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchNextcloudApp: rewrite with fetchzip & applyPatches
Date: Sun, 16 Oct 2022 22:02:43 +0000
Message-ID: <193075.rc996501268@nixpkgs.nixlore.dev>
In-Reply-To: <193075.patch.3ca9b9a8ad1b@nixpkgs.nixlore.dev>
References: <193075@nixpkgs.nixlore.dev> <193075.patch.3ca9b9a8ad1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193075#discussion_r996501268
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -1,32 +1,27 @@
> -{ stdenv, fetchurl, ... }:
> -{ name
> -, url
> -, version
> +{ stdenv, fetchzip, applyPatches, ... }:

`stdenv` does not seem to be used anymore
