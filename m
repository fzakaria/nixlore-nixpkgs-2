From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wally-cli: bump to 2.0.0
Date: Sat, 03 Oct 2020 08:36:07 +0000
Message-ID: <99405.rc499128922@nixpkgs.nixlore.dev>
In-Reply-To: <99405.patch.aba8b0799eef@nixpkgs.nixlore.dev>
References: <99405@nixpkgs.nixlore.dev> <99405.patch.aba8b0799eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99405#discussion_r499128922
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wally-cli/default.nix b/pkgs/development/tools/wally-cli/default.nix
> @@ -1,28 +1,28 @@
> -{ lib, buildGoPackage, fetchFromGitHub, pkg-config, libusb1 }:
> +{ lib, buildGoModule, fetchFromGitHub, pkg-config, libusb1 }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "wally-cli";
> -  version = "1.1.1";
> +  version = "2.0.0-linux";

I find it a bit weird to have the platform in the version, but I see that they do that to their tags.
```suggestion
  version = "2.0.0";
```
